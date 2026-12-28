class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798416062-g12f8e3"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798416062-g12f8e3/amp-darwin-arm64"
      sha256 "1badd79942e3d1e0812af2f6b31e526d5a01a69068a6e667996423f10fec712d"
    else
      url "https://static.ampcode.com/cli/0.0.1798416062-g12f8e3/amp-darwin-x64"
      sha256 "8823676443d26fa6ba142cd2a67b998de0bd0a2d67c1b818ea8267842a69b5d3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798416062-g12f8e3/amp-linux-arm64"
      sha256 "d7d55665ab80ffc7243e049c0a753f9307d7fef7dded9050f7b0dab78bfc9a66"
    else
      url "https://static.ampcode.com/cli/0.0.1798416062-g12f8e3/amp-linux-x64"
      sha256 "68f7cc6f66443c00db6e8f7f504ca9f74f7ef11fef76516f697674d285af876f"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
