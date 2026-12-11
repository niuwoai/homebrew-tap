class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.188.2/willdeep-macos-universal.tar.gz"
  version "0.188.2"
  sha256 "1a054c4bae42efe686447f114f6e46a29495c86eb19dcac1a81e15488de595ba"
  license "MIT"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
