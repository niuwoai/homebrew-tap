cask "qecho" do
  version "2.9.0"
  sha256 "6bb55627b98500777ceb01cbe7200b8172a7e1ceeebadccaa456cb75c897221f"

  url "https://github.com/xurenlu/fastv/releases/download/v#{version}/QEcho-#{version}.dmg"
  name "QEcho"
  desc "Native voice input utility"
  homepage "https://github.com/xurenlu/fastv"

  depends_on macos: :sonoma

  app "QEcho.app"
end
