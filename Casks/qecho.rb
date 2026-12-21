cask "qecho" do
  version "2.6.0-rc30"
  sha256 "8bbfba157282c1f7f8f91a89b69cce8a4e370433ee2a248b1645b9e92e77cb73"

  url "https://github.com/xurenlu/fastv/releases/download/v#{version}/QEcho-#{version}.dmg"
  name "QEcho"
  desc "Native voice input utility"
  homepage "https://github.com/xurenlu/fastv"

  depends_on macos: :sonoma

  app "QEcho.app"
end
