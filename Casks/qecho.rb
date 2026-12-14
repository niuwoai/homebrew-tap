cask "qecho" do
  version "2.6.0-rc23"
  sha256 "c01a497b0ea9e4b8350a4f602d11dd9c1c23019119db22af26d416083d371533"

  url "https://github.com/xurenlu/fastv/releases/download/v#{version}/QEcho-#{version}.dmg"
  name "QEcho"
  desc "Native voice input utility"
  homepage "https://github.com/xurenlu/fastv"

  depends_on macos: :sonoma

  app "QEcho.app"
end
