cask "qecho" do
  version "2.7.0-rc4"
  sha256 "7acc8578d20eb2030f4bde8f10612f7919c2e86f40ab31ba82bb4bf3365230f9"

  url "https://github.com/xurenlu/fastv/releases/download/v#{version}/QEcho-#{version}.dmg"
  name "QEcho"
  desc "Native voice input utility"
  homepage "https://github.com/xurenlu/fastv"

  depends_on macos: :sonoma

  app "QEcho.app"
end
