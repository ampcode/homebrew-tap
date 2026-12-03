class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796328042-g1050db"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796328042-g1050db/amp-darwin-arm64"
      sha256 "e1a433bf0d6502f6960d1afe68a09bda3b727c05f43a68fdad639aa01ae9fca5"
    else
      url "https://static.ampcode.com/cli/0.0.1796328042-g1050db/amp-darwin-x64"
      sha256 "93c2209968eebe292f70a4f008db563e425c71150d5e77f7a1531073514c7563"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796328042-g1050db/amp-linux-arm64"
      sha256 "4439bdeff23634449130a56fc2842d7d14e888da2a2be3d412c10223e0cb6da3"
    else
      url "https://static.ampcode.com/cli/0.0.1796328042-g1050db/amp-linux-x64"
      sha256 "c988b60c497534d53a62ac9556d82f3352d491e6640f87407eaa1056a69493b0"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
