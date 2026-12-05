class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.179.0/willdeep-macos-universal.tar.gz"
  version "0.179.0"
  sha256 "d63bcf894ef8a084dc653554fde87c00f69773c1e6e1b2a81acb13c0c72195c9"
  license "MIT"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
