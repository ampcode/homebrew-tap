class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798027261-ge3be1b"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798027261-ge3be1b/amp-darwin-arm64"
      sha256 "673ec1685a96c47c1352ff1a8d9bbfb18444d2e3dcf753a8efc4e5a0fb52f52d"
    else
      url "https://static.ampcode.com/cli/0.0.1798027261-ge3be1b/amp-darwin-x64"
      sha256 "64f858882c663f6021c7fdbdb288e28785795a2ef950ee6565fa843a56fcf886"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798027261-ge3be1b/amp-linux-arm64"
      sha256 "f02abbaac04b9646d5c5ba68d9807d8d807c6f37e18cb8f5ac9a58dde6e8e412"
    else
      url "https://static.ampcode.com/cli/0.0.1798027261-ge3be1b/amp-linux-x64"
      sha256 "9a75c704697041742f642649ca754e0a02047c65912645dcdb6d4eb1dd7e1d02"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
