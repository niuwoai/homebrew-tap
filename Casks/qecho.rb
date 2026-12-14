cask "qecho" do
  version "2.6.0-rc24"
  sha256 "3bb25d17d681ed84adaee6df553d43bc021261094264835d55c685e463d681dc"

  url "https://github.com/xurenlu/fastv/releases/download/v#{version}/QEcho-#{version}.dmg"
  name "QEcho"
  desc "Native voice input utility"
  homepage "https://github.com/xurenlu/fastv"

  depends_on macos: :sonoma

  app "QEcho.app"
end
