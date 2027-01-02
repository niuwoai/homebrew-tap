class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.218.0-rc4/willdeep-macos-universal.tar.gz"
  version "0.218.0-rc4"
  sha256 "136bb90ed4f8deab9c87f2793df9e8980002c7bed28e6dc2420363224d9b6475"
  license "Apache-2.0"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
