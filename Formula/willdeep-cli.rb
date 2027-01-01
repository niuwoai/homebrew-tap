class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.212.0/willdeep-macos-universal.tar.gz"
  sha256 "dc46dcfd894ad25107072396b20ed54948db29f10851a3b8efb4539d0ef8f391"
  license "Apache-2.0"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
