class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798257650-gc3bb75"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798257650-gc3bb75/amp-darwin-arm64"
      sha256 "eaf8b395d5817a344b6caa0c4129912b23156792a5633dd2fdd6fc0c95ccf4c1"
    else
      url "https://static.ampcode.com/cli/0.0.1798257650-gc3bb75/amp-darwin-x64"
      sha256 "71d450930aa1f41a08ece66facdfae061a9428be32510904fc4bb64b84be116b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798257650-gc3bb75/amp-linux-arm64"
      sha256 "51dfb5402818f97e04963b9c8ade19222758a0b748c63bae6679ff494871a9a8"
    else
      url "https://static.ampcode.com/cli/0.0.1798257650-gc3bb75/amp-linux-x64"
      sha256 "6fade22a0c76c6f4b351ab2e7b2a6ace54580b98612654dca2f6e78327f7cc47"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
