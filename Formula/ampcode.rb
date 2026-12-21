class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797840046-g9130e3"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797840046-g9130e3/amp-darwin-arm64"
      sha256 "ea6ffb1cea1f47b05890f282011d3a9a06277d552e31d5da3982e79cf1780094"
    else
      url "https://static.ampcode.com/cli/0.0.1797840046-g9130e3/amp-darwin-x64"
      sha256 "6b3110c69e718ddcef23ade329e7b4817eb6b7f9c0b49840df6f8b719e7b8d09"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797840046-g9130e3/amp-linux-arm64"
      sha256 "5ae095db43f237484f19aebc48f7ca587ff3c8d93e67b6559b13ffab14109cfc"
    else
      url "https://static.ampcode.com/cli/0.0.1797840046-g9130e3/amp-linux-x64"
      sha256 "d01d8a56219bc44b264c2f70879e9b01094918b3b77853ae6fb0217b06d8c874"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
