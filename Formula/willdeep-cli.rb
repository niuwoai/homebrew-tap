class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.188.5/willdeep-macos-universal.tar.gz"
  version "0.188.5"
  sha256 "a9feb4bb915240b7315620ea80aa67e235037cfe0e3d09e59348ed33aa04b483"
  license "MIT"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
