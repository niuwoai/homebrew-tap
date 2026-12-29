cask "qecho" do
  version "2.8.0"
  sha256 "f5d554e49ba7777af8efd54915aca9736c1aa75233acccdeabbc236f57a431ef"

  url "https://github.com/xurenlu/fastv/releases/download/v#{version}/QEcho-#{version}.dmg"
  name "QEcho"
  desc "Native voice input utility"
  homepage "https://github.com/xurenlu/fastv"

  depends_on macos: :sonoma

  app "QEcho.app"
end
