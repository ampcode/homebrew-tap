class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796788838-g1aacbc"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796788838-g1aacbc/amp-darwin-arm64"
      sha256 "d87647ac0e91b2475625b13f8553a7ca119e094f09a1d64a1a971346338d249f"
    else
      url "https://static.ampcode.com/cli/0.0.1796788838-g1aacbc/amp-darwin-x64"
      sha256 "184aa767c1858bad47837552c0cf3f488392c723a843ce80332bc55de69c9d83"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796788838-g1aacbc/amp-linux-arm64"
      sha256 "6026def1ab1cdf5aadfc8070c32f9056a637592e1a265eb96766e7991d023fb8"
    else
      url "https://static.ampcode.com/cli/0.0.1796788838-g1aacbc/amp-linux-x64"
      sha256 "a7dc74f6678d4e675157a492e75fa90361f7fadd4a9459eb09f2c8c780082317"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
