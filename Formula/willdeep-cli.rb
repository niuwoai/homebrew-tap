class WilldeepCli < Formula
  desc "Command-line client and runtime tools for WillDeep"
  homepage "https://github.com/niuwoai/willdeep-cli"
  url "https://github.com/niuwoai/willdeep-cli/releases/download/v0.211.0/willdeep-macos-universal.tar.gz"
  sha256 "4d6a57e432d7dfcc35ddc7ffdd3a1109d979c645989cf2e08d2292108ff01fae"
  license "Apache-2.0"

  def install
    bin.install "willdeep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/willdeep --version")
  end
end
