class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798300840-g386bcd"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798300840-g386bcd/amp-darwin-arm64"
      sha256 "1a979833116bf57a6d26921a5e022949f4d9ab29412060bc40e86c1414c5d4d7"
    else
      url "https://static.ampcode.com/cli/0.0.1798300840-g386bcd/amp-darwin-x64"
      sha256 "ec79d33b00438b41ac1c802e928b044d75e08454e7a016779f9c03658a7c31d6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798300840-g386bcd/amp-linux-arm64"
      sha256 "fbc2cecd59d7d848155a548eea3f54682022f9974177f0715e1c59281d646f0c"
    else
      url "https://static.ampcode.com/cli/0.0.1798300840-g386bcd/amp-linux-x64"
      sha256 "d40cda888bf4fd6c735367b4ad68026f494ff6242aa5efae2dec037a753c0c50"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
