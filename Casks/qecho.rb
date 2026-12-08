cask "qecho" do
  version "2.6.0-rc15"
  sha256 "7dcb130a49e60103ff09bd5a1cf5547bc92427375d65034b05aaca238d35aeab"

  url "https://github.com/xurenlu/fastv/releases/download/v#{version}/QEcho-#{version}.dmg"
  name "QEcho"
  desc "Native voice input utility"
  homepage "https://github.com/xurenlu/fastv"

  depends_on macos: :sonoma

  app "QEcho.app"
end
