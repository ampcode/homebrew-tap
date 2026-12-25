class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798200054-gda733e"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798200054-gda733e/amp-darwin-arm64"
      sha256 "572efb27eb3f4b54294c6b344d565e9d428532e4c5a4c2801949def033d82f18"
    else
      url "https://static.ampcode.com/cli/0.0.1798200054-gda733e/amp-darwin-x64"
      sha256 "7f35ac3eb3a3e6f3a3ee6376a225c491c314346ce32d57748c6f314acb74e255"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798200054-gda733e/amp-linux-arm64"
      sha256 "924e9bf54ed851efb71d3e88dc45a66c9ac7616c6d26876c02c7d8d0ee45abfd"
    else
      url "https://static.ampcode.com/cli/0.0.1798200054-gda733e/amp-linux-x64"
      sha256 "7acbe6e6fba9bfee4324d1a47e71b52f26f27d96b652980288222603ac2752e8"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
