cask "qecho" do
  version "2.12.0-rc1"
  sha256 "9bcae7f8d85236ccfbe5f6fff5322534fd01f97f6841e5586bac1e70c48a7cdd"

  url "https://github.com/xurenlu/fastv/releases/download/v#{version}/QEcho-#{version}.dmg"
  name "QEcho"
  desc "Native voice input utility"
  homepage "https://github.com/xurenlu/fastv"

  depends_on macos: :sonoma

  app "QEcho.app"
end
