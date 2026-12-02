class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.171.0/willdeep-macos-universal.tar.gz"
  version "0.171.0"
  sha256 "2da18e5d22823c627becd600b68974ccfc494ec315408d39e9428c7cf71ced99"
  license "MIT"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
