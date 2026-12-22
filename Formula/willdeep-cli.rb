class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.198.4/willdeep-macos-universal.tar.gz"
  sha256 "0c51f23b2a3d8ad8cee6fc1c4c6c155101b320c19b1f24167279041bf30360e6"
  license "Apache-2.0"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
