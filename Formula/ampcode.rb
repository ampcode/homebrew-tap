class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796184056-g2f9fa2"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796184056-g2f9fa2/amp-darwin-arm64"
      sha256 "6794a640ee1dee4720afd12f0af5e55a9da76193e0fbee5b01307515cf45586f"
    else
      url "https://static.ampcode.com/cli/0.0.1796184056-g2f9fa2/amp-darwin-x64"
      sha256 "f6712531d23e48179ff990a7984034e6ccb88ace03e44c853ea1deae89212560"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796184056-g2f9fa2/amp-linux-arm64"
      sha256 "a5ca669729da3682a28d05174ce6ca42b5e6af7bfe54f9f98a667442a325695c"
    else
      url "https://static.ampcode.com/cli/0.0.1796184056-g2f9fa2/amp-linux-x64"
      sha256 "1e3422865667f357e1d6d0e61753c80878f806454a24c97e495e0ff726a10c10"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
