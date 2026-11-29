cask "willdeep-desktop" do
  version "0.166.0-rc2"
  sha256 "ebb1dd1259f1de6e986bc524da7de9b06eecbfb8df35465d0e7b06dcad919aff"

  url "https://img.niuwoai.com/mac-apps/WillDeep-Desktop-#{version}-macOS-universal-notarized.dmg"
  name "WillDeep Desktop"
  desc "Desktop workspace for local AI tasks"
  homepage "https://willdeep.com/products/mac/"

  livecheck do
    skip "Release candidates are published as versioned desktop installers"
  end

  depends_on macos: :sonoma

  app "WillDeep Desktop.app"

  zap trash: "~/Library/Logs/WillDeep Desktop"
end
