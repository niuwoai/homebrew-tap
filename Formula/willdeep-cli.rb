class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.180.1/willdeep-macos-universal.tar.gz"
  sha256 "32aee89a70fb1c20f591d3f1d3468f09777b851ad7d77ab6baa7ce88891960ef"
  license "MIT"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
