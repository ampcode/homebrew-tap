class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796486443-g983160"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796486443-g983160/amp-darwin-arm64"
      sha256 "a188764794b1572e0b72350e65edc4d77ce32e370f4ae3520b7eb82056270f83"
    else
      url "https://static.ampcode.com/cli/0.0.1796486443-g983160/amp-darwin-x64"
      sha256 "147d5bc97b4ad8980c2122c2c23d29bc4e4346930f9e11dba974376ef52f0f2d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796486443-g983160/amp-linux-arm64"
      sha256 "bf06a02d0b6a542a1a090b361c549593adfec4a7fc06b4e5800abe902dcac089"
    else
      url "https://static.ampcode.com/cli/0.0.1796486443-g983160/amp-linux-x64"
      sha256 "b1a7e14f4f9339a04d3d00aa4d38c1a442405188205c0ea920ce77845f39ae49"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
