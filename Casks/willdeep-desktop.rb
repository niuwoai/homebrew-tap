cask "willdeep-desktop" do
  version "0.188.3-rc1"
  sha256 "e1774b91a65302824c373134bdd594bad9af04c07ef36aea65cfcac502ac5dc4"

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
