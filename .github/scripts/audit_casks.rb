# frozen_string_literal: true

require 'json'
require 'open3'

# Keep download, checksum, metadata and style errors blocking across the tap.
# Only an independently confirmed newer upstream version of an unchanged cask
# is advisory. Manual runs (no base) report every Homebrew failure as fatal.
module CaskAudit
  ROOT = File.expand_path('../..', __dir__)
  TAP = 'niuwoai/tap'
  CASKS = %w[willdeep-desktop timebill qeditor gitwise qmarkview qecho qmailmate museterm].freeze
  SUMMARY = /\A(?:Error: |::error::)1 problem in 1 cask detected\.\z/
  UPDATE = /\A(.+\/Casks\/([a-z0-9@+_-]+)\.rb): \* Version '([0-9A-Za-z.+,_-]+)' differs from '([0-9A-Za-z.+,_-]+)' retrieved by livecheck\.\z/

  module_function

  # GitHub sends an all-zero before SHA on the first push of a new branch.
  def base_commit(env)
    base = env['AUDIT_BASE']
    return base unless base == '0' * 40 && env['GITHUB_EVENT_NAME'] == 'push'

    default = env['DEFAULT_BRANCH']
    return unless default && env['GITHUB_REF_TYPE'] == 'branch' && env['GITHUB_REF_NAME'] != default

    sha, _, status = Open3.capture3('git', '-C', ROOT, 'merge-base', 'HEAD', "refs/remotes/origin/#{default}")
    return sha.strip if status.success?

    warn 'Missing merge base for new branch. All upstream version checks remain blocking.'
    nil
  end

  def unchanged?(base, file, audited_path)
    return false unless /\A[0-9a-f]{40}\z/.match?(base) && File.file?(audited_path)

    original, _, status = Open3.capture3('git', '-C', ROOT, 'show', "#{base}:#{file}", binmode: true)
    status.success? && original == File.binread(File.join(ROOT, file)) && original == File.binread(audited_path)
  end

  def newer_version?(name, current, latest)
    json, _, status = Open3.capture3('brew', 'livecheck', '--json', '--cask', "#{TAP}/#{name}")
    unless status.success?
      warn "Cannot confirm upstream version of #{name} (livecheck exit #{status.exitstatus || 'interrupted'})"
      return false
    end

    results = JSON.parse(json)
    return false unless results.is_a?(Array) && results.size == 1 && results.first.is_a?(Hash) && results.first['cask'] == name

    version = results.first['version']
    version.is_a?(Hash) && version.values_at('current', 'latest', 'outdated') == [current, latest, true]
  rescue JSON::ParserError => e
    warn "Cannot parse livecheck output for #{name} (#{e.class})"
    false
  end

  def advisory(name, base, output, errors, code)
    return unless code == 1 && SUMMARY.match?(errors.strip)

    issues = output.lines.grep(/: \* /)
    return unless issues.one?

    match = UPDATE.match(issues.first.chomp)
    return unless match && match[2] == name && match[3] != match[4]
    return unless unchanged?(base, "Casks/#{name}.rb", match[1])
    return unless newer_version?(name, match[3], match[4])

    "#{name} is unchanged at #{match[3]}. Upstream now offers #{match[4]}."
  end

  MAX_ATTEMPTS = 3

  def timeout_only?(name, output, errors, code)
    return false unless code == 1 && SUMMARY.match?(errors.strip)

    issues = output.lines.grep(/: \* /)
    token = Regexp.escape(name)
    issues.one? && %r{\A.+/Casks/#{token}\.rb: \* exception while auditing #{token}: curl: \(28\) Operation timed out after \d+ milliseconds with 0 bytes received\z}.match?(issues.first.chomp)
  end

  def audit(name)
    MAX_ATTEMPTS.times do |attempt|
      result = Open3.capture3('brew', 'audit', '--strict', '--online', '--display-filename', '--cask', "#{TAP}/#{name}")
      out, err, status = result
      return result if attempt + 1 == MAX_ATTEMPTS || !timeout_only?(name, out, err, status.exitstatus)

      warn "Zero-byte timeout auditing #{name}; retrying full audit (#{attempt + 2}/#{MAX_ATTEMPTS})"
    end
  end

  def check(name, base)
    puts "Auditing #{name}"
    out, err, status = audit(name)
    return true if status.success?

    message = advisory(name, base, out, err, status.exitstatus)
    if message
      puts "::warning file=Casks/#{name}.rb::#{message}"
      return true
    end

    # Never include signed asset URLs in the job log.
    warn "Audit failed for #{name} (#{status.exitstatus || 'interrupted'})"
    [out, err].each do |text|
      text.each_line { |line| warn "  #{line.gsub(%r{https?://\S+}, '[url]')}" }
    end
    false
  end
end

if $PROGRAM_NAME == __FILE__
  base = CaskAudit.base_commit(ENV)
  results = CaskAudit::CASKS.map { |name| CaskAudit.check(name, base) }
  exit 1 unless results.all?
end
