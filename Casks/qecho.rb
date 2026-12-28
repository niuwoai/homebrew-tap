cask "qecho" do
  version "2.7.0-rc2"
  sha256 "c98b7356babbed84ca28574a3657f76a586f8ea7567a9e05ce3d0514dcb4a0c4"

  url "https://github.com/xurenlu/fastv/releases/download/v#{version}/QEcho-#{version}.dmg"
  name "QEcho"
  desc "Native voice input utility"
  homepage "https://github.com/xurenlu/fastv"

  depends_on macos: :sonoma

  app "QEcho.app"
end
