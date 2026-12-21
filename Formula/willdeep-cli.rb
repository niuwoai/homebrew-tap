class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.198.3/willdeep-macos-universal.tar.gz"
  version "0.198.3"
  sha256 "49da0379604633e6bb1546a360483d2966a3a8197c57baa450d81fd7f7877efb"
  license "Apache-2.0"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
