class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.179.1/willdeep-macos-universal.tar.gz"
  version "0.179.1"
  sha256 "67ff73396a2972b2dfa731785ab46dc18f2a0883fe9113902a1d39e796a9ae9e"
  license "MIT"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
