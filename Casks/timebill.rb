cask "timebill" do
  version "1.2.0-rc3"
  sha256 "dbe9dec8c012d0d99eef172cc986374fed5a535e4101ff9776501a5c374234c5"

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
