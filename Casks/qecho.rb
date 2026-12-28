cask "qecho" do
  version "2.7.0-rc5"
  sha256 "ea8c3264c03b8c1be4bd45a5960f8ac1294119472b3094123329ada328ce8e73"

  url "https://github.com/xurenlu/fastv/releases/download/v#{version}/QEcho-#{version}.dmg"
  name "QEcho"
  desc "Native voice input utility"
  homepage "https://github.com/xurenlu/fastv"

  depends_on macos: :sonoma

  app "QEcho.app"
end
