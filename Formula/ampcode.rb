class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796932842-gda495f"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796932842-gda495f/amp-darwin-arm64"
      sha256 "b6f4759e28b748b95f2565583b9d38772161102e06aa939bad4abf32a883a427"
    else
      url "https://static.ampcode.com/cli/0.0.1796932842-gda495f/amp-darwin-x64"
      sha256 "d6dbe4be40d3cf04f8cc0201bf8f1e5b9879f488dadee2583afad2ffe052d74f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796932842-gda495f/amp-linux-arm64"
      sha256 "73c72774f020bf2a28ce93d1317ea3589a0691ac96f0dc5355abc9272346da82"
    else
      url "https://static.ampcode.com/cli/0.0.1796932842-gda495f/amp-linux-x64"
      sha256 "7a2cbb670d977fc7094034d1f6cb3979bb4397cd4a4e3b99bb1831b77ca4d29e"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
