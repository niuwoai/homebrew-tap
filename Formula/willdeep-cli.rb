class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.182.0-rc1/willdeep-macos-universal.tar.gz"
  version "0.182.0-rc1"
  sha256 "fd9e65c370ec68ece18b829c40b09bcb5f363989b9b329256e3679b18d9f277c"
  license "MIT"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
