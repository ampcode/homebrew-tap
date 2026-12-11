class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797019240-g619c61"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797019240-g619c61/amp-darwin-arm64"
      sha256 "4c02b6d91c06ecfc828acc0580a9dd84f44046277f99edca82c24b2e675b03c1"
    else
      url "https://static.ampcode.com/cli/0.0.1797019240-g619c61/amp-darwin-x64"
      sha256 "9da15d0a9cf22142dad5fdbd7a16b5e8305828afd555e137472201b7079f991d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797019240-g619c61/amp-linux-arm64"
      sha256 "1f31276cc5549fe440077598a8066e98d3a7e8a2203a6e5ba85c323413920253"
    else
      url "https://static.ampcode.com/cli/0.0.1797019240-g619c61/amp-linux-x64"
      sha256 "1445334fd2a0fffe05fc526395d1bc1b8b0fbd278543f9ccbcfc6954642e424b"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
