class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.195.0-rc2/willdeep-macos-universal.tar.gz"
  version "0.195.0-rc2"
  sha256 "66ed5493b867fc95676f8c4efb670ea0ed8e9736c7d7499e153560d7c31e555f"
  license "MIT"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
