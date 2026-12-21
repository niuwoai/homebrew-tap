cask "willdeep-desktop" do
  version "0.198.3"
  sha256 "8ad717d453171e1a9b2db1a7fc253d8bfb566a59b2c8560f8e1140f0f9603bf2"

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
