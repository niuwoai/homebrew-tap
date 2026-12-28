cask "qecho" do
  version "2.7.0-rc3"
  sha256 "7e5ec6f98dfb4b8d021267c560513d8f23222d132c3c968b210dc30ef6285d5f"

  url "https://github.com/xurenlu/fastv/releases/download/v#{version}/QEcho-#{version}.dmg"
  name "QEcho"
  desc "Native voice input utility"
  homepage "https://github.com/xurenlu/fastv"

  depends_on macos: :sonoma

  app "QEcho.app"
end
