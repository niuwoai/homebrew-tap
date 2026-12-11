cask "timebill" do
  version "1.2.0"
  sha256 "45e906318e216342b80f5de66d7777349c436c961825d53c8f4303e641d2a6b9"

  url "https://img.niuwoai.com/mac-apps/TimeBill-#{version}.dmg"
  name "TimeBill"
  desc "Time tracking application"
  homepage "https://some.im/zh/apps/timebill"

  livecheck do
    skip "No public update feed"
  end

  depends_on macos: :sonoma

  app "TimeBill.app"
end
