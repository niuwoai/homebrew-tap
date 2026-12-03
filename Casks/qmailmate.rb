cask "qmailmate" do
  version "5.5.0-rc4"
  sha256 "044d227dcbd7ca2a803f9b97adc0e8e6f022349c47c600754f6aa80ba912baad"

  url "https://img.niuwoai.com/mac-apps/QMailMate-#{version}.dmg"
  name "QMailMate"
  desc "Native email client"
  homepage "https://some.im/zh/apps/musemail"

  livecheck do
    url "https://some.im/api/v1/public/app-updates/appcast.xml?app_id=musemail&platform=macos&channel=stable"
    strategy :sparkle, &:short_version
  end

  depends_on macos: :sonoma

  app "QMailMate.app"
end
