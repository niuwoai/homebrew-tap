cask "qeditor" do
  version "2.6.0-rc2"
  sha256 "41a5d69ef72e431ef0c2505d433e0383f27ec6b33bd72d8fa30eb418595fe4c1"

  url "https://img.niuwoai.com/mac-apps/Qeditor-#{version}.dmg"
  name "MuseEditor"
  desc "Native Markdown editor"
  homepage "https://some.im/zh/apps"

  livecheck do
    url "https://some.im/api/v1/public/app-updates/appcast.xml?app_id=qeditor&platform=macos&channel=stable"
    strategy :sparkle, &:short_version
  end

  depends_on macos: :ventura

  app "MuseEditor.app"
end
