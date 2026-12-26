class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798286451-gb7ff14"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798286451-gb7ff14/amp-darwin-arm64"
      sha256 "dd5e4e59e106f846695fbf68c6050e61a388a5165814e4d3d5941fd6ea6b3c1d"
    else
      url "https://static.ampcode.com/cli/0.0.1798286451-gb7ff14/amp-darwin-x64"
      sha256 "9fc9b7d8b5b3468476f598d5cbe62e31fa2037ad5a263667caca04c7a006ade6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798286451-gb7ff14/amp-linux-arm64"
      sha256 "e1895a65c1f67484c7bc1a2f1343bba2a008d00b4b1f8bade581d0be98606834"
    else
      url "https://static.ampcode.com/cli/0.0.1798286451-gb7ff14/amp-linux-x64"
      sha256 "7db541bc614d475d12cf0934c2409637e1aa069c191a874ff694b25e008b41f3"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
