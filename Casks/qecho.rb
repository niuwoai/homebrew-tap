cask "qecho" do
  version "2.7.0-rc1"
  sha256 "b34e189d4c5ae42c7a61be82ab28cfe45622895ff10ea63ae394fe593eb0fe53"

  url "https://github.com/xurenlu/fastv/releases/download/v#{version}/QEcho-#{version}.dmg"
  name "QEcho"
  desc "Native voice input utility"
  homepage "https://github.com/xurenlu/fastv"

  depends_on macos: :sonoma

  app "QEcho.app"
end
