class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.195.0-rc1/willdeep-macos-universal.tar.gz"
  version "0.195.0-rc1"
  sha256 "0c3e2e07e6fe097555622f380cfb58c4f750b5e77ca8f78b6a4b16fd7ec51106"
  license "MIT"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
