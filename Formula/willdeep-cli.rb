class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.187.0-rc9/willdeep-macos-universal.tar.gz"
  version "0.187.0-rc9"
  sha256 "765bf48b9154020e3730cf97aa9783bcee8f414ef040448ed9352df0ab82d0cc"
  license "MIT"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
