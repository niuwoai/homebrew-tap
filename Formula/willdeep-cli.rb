class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.201.0/willdeep-macos-universal.tar.gz"
  sha256 "2e6721b356fadc026cac60328e9f97389161b04fd38052b4dc26e0e267f4cb96"
  license "Apache-2.0"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
