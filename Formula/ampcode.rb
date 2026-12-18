class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797574446-g0929ff"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797574446-g0929ff/amp-darwin-arm64"
      sha256 "0a120d7568cabfbce03e59e0a6d240fac3017d857eef7991ee764adda04d35b2"
    else
      url "https://static.ampcode.com/cli/0.0.1797574446-g0929ff/amp-darwin-x64"
      sha256 "6b10478daf1161c488c1f820d883a5ecf83da793af67df001b9d0c62947b48eb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797574446-g0929ff/amp-linux-arm64"
      sha256 "89e1382aa143a289024e792e73b656bb30bfc98ffa29224940037e20db8c5158"
    else
      url "https://static.ampcode.com/cli/0.0.1797574446-g0929ff/amp-linux-x64"
      sha256 "dbb44ea6366e52a89bedb52f212cccfa07e39ff8aaad3b246b596d8688cff5ec"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
