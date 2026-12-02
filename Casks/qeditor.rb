cask "qeditor" do
  version "2.7.0-rc4"
  sha256 "7070ee9ae6dc5d32fb6e50ed264276dd9e437de5f3f8909874714274d25aed72"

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
