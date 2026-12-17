# frozen_string_literal: true

require 'minitest/autorun'
require_relative 'audit_casks'

class CaskAuditTest < Minitest::Test
  BASE = 'a' * 40
  PATH = '/opt/homebrew/Library/Taps/niuwoai/homebrew-tap/Casks/example.rb'
  MESSAGE = "#{PATH}: * Version '1.0-rc1' differs from '1.0' retrieved by livecheck.\n"
  SUMMARY = '::error::1 problem in 1 cask detected.'
  VERSION = { 'current' => '1.0-rc1', 'latest' => '1.0', 'outdated' => true }.freeze
  SUCCESS = Struct.new(:success?).new(true)

  def advisory(message: MESSAGE, summary: SUMMARY, code: 1, unchanged: true, newer: true)
    CaskAudit.stub(:unchanged?, unchanged) do
      CaskAudit.stub(:newer_version?, newer) do
        CaskAudit.advisory('example', BASE, message, summary, code)
      end
    end
  end

  def test_only_confirmed_updates_of_unchanged_casks_are_advisory
    assert_match(/1\.0-rc1/, advisory)
    assert advisory(summary: 'Error: 1 problem in 1 cask detected.')
    assert_nil advisory(unchanged: false)
    assert_nil advisory(newer: false)
    assert_nil advisory(message: MESSAGE.sub('example.rb', 'other.rb'))
    assert_nil advisory(message: MESSAGE.sub("'1.0'", "''"))
  end

  def test_fail_closed_on_check_errors_or_unrecognized_output
    assert_nil advisory(code: 2)
    assert_nil advisory(code: nil)
    assert_nil advisory(message: "#{PATH}: * SHA-256 mismatch")
    assert_nil advisory(message: MESSAGE + "#{PATH}: * Home page unreachable\n")
    assert_nil advisory(summary: '::error::2 problems in 1 cask detected.')
    assert_nil advisory(summary: "retry failed\n#{SUMMARY}")
    refute CaskAudit.unchanged?(nil, 'Casks/example.rb', PATH)
    refute CaskAudit.unchanged?('invalid', 'Casks/example.rb', PATH)
  end

  def test_version_confirmation_requires_same_package_and_exact_versions
    matches = lambda do |name, version|
      data = JSON.generate([{ cask: name, version: version }])
      Open3.stub(:capture3, [data, '', SUCCESS]) { CaskAudit.newer_version?('example', '1.0-rc1', '1.0') }
    end
    assert matches.call('example', VERSION)
    refute matches.call('other', VERSION)
    refute matches.call('example', VERSION.merge('outdated' => false))
    refute matches.call('example', VERSION.merge('latest' => '1.1'))
    refute matches.call('example', VERSION.merge('current' => '0.9'))
  end

  def test_compare_both_checkout_and_audited_copy_to_the_base
    file = 'Casks/willdeep-desktop.rb'
    path = File.join(CaskAudit::ROOT, file)
    original = File.binread(path)
    Open3.stub(:capture3, [original, '', SUCCESS]) do
      assert CaskAudit.unchanged?(BASE, file, path)
      refute CaskAudit.unchanged?(BASE, file, __FILE__)
      refute CaskAudit.unchanged?(BASE, 'Casks/qecho.rb', path)
    end
  end
end
