class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796947272-g06c364"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796947272-g06c364/amp-darwin-arm64"
      sha256 "2bfe01143facc71fd4919e731aff30a6b73a10fdb59e8cd8b103ca628af44c1b"
    else
      url "https://static.ampcode.com/cli/0.0.1796947272-g06c364/amp-darwin-x64"
      sha256 "66700c8a630d8b8cdce262a2bf64c68a4790113906a9e98d7c978948e658743f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796947272-g06c364/amp-linux-arm64"
      sha256 "6d8adb59f0707c2cdae9772c6179ee1cd09c8d55858793baa7d4bd3252bbeef2"
    else
      url "https://static.ampcode.com/cli/0.0.1796947272-g06c364/amp-linux-x64"
      sha256 "c8a380cec175ae623212eef09181190ef653099273158e8313688d9bc6caf24d"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
