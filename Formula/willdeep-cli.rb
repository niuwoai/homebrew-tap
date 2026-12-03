class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.174.0-rc1/willdeep-macos-universal.tar.gz"
  version "0.174.0-rc1"
  sha256 "83991b8766cf8609a7a3012ff211fa9f74ab00dbd2f29065918e606e898840f3"
  license "MIT"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
