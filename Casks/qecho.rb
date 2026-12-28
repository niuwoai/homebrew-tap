cask "qecho" do
  version "2.7.0"
  sha256 "a50f8accd290369216621ebb3e39da5be32b28506b61324bb467c8306ce25795"

  url "https://github.com/xurenlu/fastv/releases/download/v#{version}/QEcho-#{version}.dmg"
  name "QEcho"
  desc "Native voice input utility"
  homepage "https://github.com/xurenlu/fastv"

  depends_on macos: :sonoma

  app "QEcho.app"
end
