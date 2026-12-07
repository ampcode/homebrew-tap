class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796644840-g67469f"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796644840-g67469f/amp-darwin-arm64"
      sha256 "ac27004a6988de01ff4812ec315a094f181d714e3292539ce38d316d03b500d7"
    else
      url "https://static.ampcode.com/cli/0.0.1796644840-g67469f/amp-darwin-x64"
      sha256 "859e2cdc23d3dd51845294224e09ee37b8c182f1fc6273d7d31ce8231c6545fe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796644840-g67469f/amp-linux-arm64"
      sha256 "0f756ab24a28f2897d06a30873c54fd784c4e3c4c17256a8c9104318673c339e"
    else
      url "https://static.ampcode.com/cli/0.0.1796644840-g67469f/amp-linux-x64"
      sha256 "c02099e4b53d019caeaf133922693d0072e59c5e1a7ccf1841c8eb05a133238e"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
