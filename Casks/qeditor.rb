cask "qeditor" do
  version "2.7.0-rc3"
  sha256 "5e54ba584d7bd282e852f7f134826f97c9c05c855841de1096695e9cde31a45a"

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
