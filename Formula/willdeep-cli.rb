class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.206.0/willdeep-macos-universal.tar.gz"
  sha256 "ff5365291ac1885ff3e57121a03a2c3782e1628c5027d34b559e5f92f97d7c44"
  license "Apache-2.0"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
