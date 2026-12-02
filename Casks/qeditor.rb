cask "qeditor" do
  version "2.7.0-rc2"
  sha256 "cc5f938dfdf8cbafa064416dfb4ece2c4a2aa7f06e0d4ed297ae45b03dd28575"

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
