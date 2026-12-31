class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798689656-g46c18b"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798689656-g46c18b/amp-darwin-arm64"
      sha256 "b7d8c2a25bfd36b224aa2310b8eba0d1ab7e127bdac834571685a39f419d2a34"
    else
      url "https://static.ampcode.com/cli/0.0.1798689656-g46c18b/amp-darwin-x64"
      sha256 "1654e5641fbab3a4691d654c43348d1dc0f4053eb943ae8814291b6ddff22f18"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798689656-g46c18b/amp-linux-arm64"
      sha256 "2cf3c0a6882002d1874be39921d84a68af3a7aea7245a457f5b9952f6e932165"
    else
      url "https://static.ampcode.com/cli/0.0.1798689656-g46c18b/amp-linux-x64"
      sha256 "286500a9c80e4091b0b006803973334c3b932d3ed75140240266b70ee97fd441"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
