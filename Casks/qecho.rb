cask "qecho" do
  version "2.6.0-rc18"
  sha256 "2152c64a1ce15393b37bb0ef42a5af21e1b4339c0d0a7caa78653ac96537b754"

  url "https://github.com/xurenlu/fastv/releases/download/v#{version}/QEcho-#{version}.dmg"
  name "QEcho"
  desc "Native voice input utility"
  homepage "https://github.com/xurenlu/fastv"

  depends_on macos: :sonoma

  app "QEcho.app"
end
