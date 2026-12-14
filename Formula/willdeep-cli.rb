class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.189.0/willdeep-macos-universal.tar.gz"
  version "0.189.0"
  sha256 "ef429568f5add08d38e766b303ef41d6b0f3974acef0d107d5ac5f403d2a1990"
  license "MIT"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
