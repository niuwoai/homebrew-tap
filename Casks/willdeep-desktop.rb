cask "willdeep-desktop" do
  version "0.201.0"
  sha256 "be31f25c72a120fd74d69e430613d2f86f892c4e80e1c9ddf30154334134d475"

  url "https://img.niuwoai.com/mac-apps/WillDeep-Desktop-#{version}-macOS-universal.dmg"
  name "WillDeep Desktop"
  desc "Desktop workspace for local AI tasks"
  homepage "https://willdeep.com/products/mac/"

  livecheck do
    skip "Desktop releases are not published to a Sparkle appcast"
  end

  depends_on macos: :sonoma

  app "WillDeep Desktop.app", target: "WillDeep Desktop.app" do
    version_command = %Q(defaults read "#{appdir}/WillDeep Desktop.app/Contents/Info" CFBundleShortVersionString)
    print_installed_version command: version_command
    verify_installed_version version.before_comma
  end

  zap trash: "~/Library/Logs/WillDeep Desktop"
end
