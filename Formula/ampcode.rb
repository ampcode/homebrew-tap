class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797739248-g1dab72"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797739248-g1dab72/amp-darwin-arm64"
      sha256 "e864dfcf791b12844deaad664a23622cae0db7a8d5b8509ee4de964336fd4f84"
    else
      url "https://static.ampcode.com/cli/0.0.1797739248-g1dab72/amp-darwin-x64"
      sha256 "b07659b0765392b7d2c11dcc074af7a91f83c92535a9d1e5b2785790df9ab58e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797739248-g1dab72/amp-linux-arm64"
      sha256 "5b2851bf7250e2479eaca308c1bf8ab5a96dfc425f7ac3fb84c9c23c86b8e5f7"
    else
      url "https://static.ampcode.com/cli/0.0.1797739248-g1dab72/amp-linux-x64"
      sha256 "9ef88ad75a5e32c321b94ff1780928fa341b5897a4cfee2305d2a65275443cb0"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
