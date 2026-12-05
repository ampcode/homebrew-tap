class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796443236-gd6e5b2"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796443236-gd6e5b2/amp-darwin-arm64"
      sha256 "c5c33342a357d77632df9ff83b33175d4772dc5f4ce37b0e75d6fa8ba84070f1"
    else
      url "https://static.ampcode.com/cli/0.0.1796443236-gd6e5b2/amp-darwin-x64"
      sha256 "179cf797c17270e990c2399960e684441b09f63c0259f8da3833d1ca8b8845d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796443236-gd6e5b2/amp-linux-arm64"
      sha256 "fc9468d3bba3c662b1f948817b81079850a0ef69f2e33327f3e110e604a31ffe"
    else
      url "https://static.ampcode.com/cli/0.0.1796443236-gd6e5b2/amp-linux-x64"
      sha256 "999f2d1711377adc2e9c46fa410bb7c5f628f01e9eacdc85e31d90b76eac9ff5"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
