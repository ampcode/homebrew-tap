class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1795924841-ge17ddd"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1795924841-ge17ddd/amp-darwin-arm64"
      sha256 "297352cc5332afc070e789909aa1803e5b80b8169f92a35b12a7ec670b6fcb92"
    else
      url "https://static.ampcode.com/cli/0.0.1795924841-ge17ddd/amp-darwin-x64"
      sha256 "7f5d057268d329ad276756d02dc8f2bad59f2ebb0cc6f07e30b92db82d2679a5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1795924841-ge17ddd/amp-linux-arm64"
      sha256 "bec914338b8c2a1d48ecfc1966b915c780e735339a112205f78d07e1cfaabb79"
    else
      url "https://static.ampcode.com/cli/0.0.1795924841-ge17ddd/amp-linux-x64"
      sha256 "41eeb82d0ed4d765ce4f4b82d0c115eb9287b1e73918b81470f47c18222197ff"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
