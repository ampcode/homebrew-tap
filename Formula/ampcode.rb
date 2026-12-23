class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797998449-g2bdac0"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797998449-g2bdac0/amp-darwin-arm64"
      sha256 "f0c45442af2bcada3adbd3389e0531bd1df4de8eb04fa24b098939733006fe46"
    else
      url "https://static.ampcode.com/cli/0.0.1797998449-g2bdac0/amp-darwin-x64"
      sha256 "2ddce9391b37996de78f218f4a15ac7ef5fb1c7eccdd8a3fe729c955dd4973e4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797998449-g2bdac0/amp-linux-arm64"
      sha256 "abcd3939b1897bb6e474803a1626a97e56c565c139e1763d2366140383c58b90"
    else
      url "https://static.ampcode.com/cli/0.0.1797998449-g2bdac0/amp-linux-x64"
      sha256 "969cd35c34307e1efd80bf28df3408354cf302234a1d478dfb12e290a3cfe5d7"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
