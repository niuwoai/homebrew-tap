class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.181.1/willdeep-macos-universal.tar.gz"
  sha256 "35b485eef4f78f7a397ece0ccb98abf108996d7d334d9fd0901f8ac8e5412887"
  license "MIT"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
