class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798560054-gadc556"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798560054-gadc556/amp-darwin-arm64"
      sha256 "5cb2f6f374eab6b1c8b2e26a408d1560782b6a75f75ed5c3ff42f6e0ae5bc4e1"
    else
      url "https://static.ampcode.com/cli/0.0.1798560054-gadc556/amp-darwin-x64"
      sha256 "66ee6eabaf4d53e2a08d049c72dfe1c63263ae50f6196fe516a4cd6627257283"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798560054-gadc556/amp-linux-arm64"
      sha256 "aff14e4e24273466af8fab0bf1f5040fcdd0f6304bd0da5017e48cd61404650e"
    else
      url "https://static.ampcode.com/cli/0.0.1798560054-gadc556/amp-linux-x64"
      sha256 "c1b03dbf6bfd66175ce6bdc9435beee5b8e0d92ba49e927e07120c0e11272b36"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
