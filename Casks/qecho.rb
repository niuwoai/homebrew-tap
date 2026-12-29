cask "qecho" do
  version "2.10.0"
  sha256 "840960a18592e12362c1599d65a1312be795085ebaf2e5c811700e7e5353df21"

  url "https://github.com/xurenlu/fastv/releases/download/v#{version}/QEcho-#{version}.dmg"
  name "QEcho"
  desc "Native voice input utility"
  homepage "https://github.com/xurenlu/fastv"

  depends_on macos: :sonoma

  app "QEcho.app"
end
