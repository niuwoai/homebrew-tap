class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.188.1/willdeep-macos-universal.tar.gz"
  version "0.188.1"
  sha256 "c263213be4cccb909285ee0a0cd3d5c6e5926d42bdd9a20e58d1ea5eb00bc3ad"
  license "MIT"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
