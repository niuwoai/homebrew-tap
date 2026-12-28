class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.203.0/willdeep-macos-universal.tar.gz"
  sha256 "54b5fa8d8d286b8715ac331d7b4bc724f000e2fd96dcd807191f3be03f6efd86"
  license "Apache-2.0"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
