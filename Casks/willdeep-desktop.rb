cask "willdeep-desktop" do
  version "0.166.0-rc2"
  sha256 :no_check

  url "https://img.niuwoai.com/mac-apps/latest/WillDeep-Desktop.dmg"
  name "WillDeep Desktop"
  desc "Desktop workspace for local AI tasks"
  homepage "https://willdeep.com/products/mac/"

  livecheck do
    skip "The public installer URL always serves the current desktop release"
  end

  depends_on macos: :sonoma

  app "WillDeep Desktop.app", target: "WillDeep Desktop.app" do
    version_command = %Q(defaults read "#{appdir}/WillDeep Desktop.app/Contents/Info" CFBundleShortVersionString)
    print_installed_version command: version_command
    verify_installed_version version.before_comma
  end

  zap trash: "~/Library/Logs/WillDeep Desktop"
end
