cask "gitwise" do
  version "2.13.0-rc2"
  sha256 "c615c37c42420e9ce3da9d860a6dd1efcdadf31f0cf82a9bfa84dceb057f5ade"

  url "https://img.niuwoai.com/mac-apps/MuseGit-#{version}.dmg"
  name "MuseGit"
  desc "Native Git client"
  homepage "https://some.im/zh/apps/gitwise"

  livecheck do
    url "https://some.im/api/v1/public/app-updates/appcast.xml?app_id=gitwise&platform=macos&channel=stable"
    strategy :sparkle, &:short_version
  end

  depends_on macos: :ventura

  app "MuseGit.app"
end
