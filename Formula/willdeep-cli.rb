class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.196.0-rc1/willdeep-macos-universal.tar.gz"
  version "0.196.0-rc1"
  sha256 "68defb83948a96549c51246a7d0af15b0a9aa5381194259d0c7691be97d2d549"
  license "MIT"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
