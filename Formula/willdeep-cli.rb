class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.175.0-rc1/willdeep-macos-universal.tar.gz"
  version "0.175.0-rc1"
  sha256 "9b9d04d8c766a20a607c37a7c917975b4ade6926ec030833999c4e855ca6585f"
  license "MIT"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
