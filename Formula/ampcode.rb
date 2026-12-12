class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797076851-gf71995"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797076851-gf71995/amp-darwin-arm64"
      sha256 "08b703f756c1dfb2bca574ecd6835bd54401501caa90297679945300447a7b5d"
    else
      url "https://static.ampcode.com/cli/0.0.1797076851-gf71995/amp-darwin-x64"
      sha256 "ef96bb188682dec66021eca26df2ab4d3e517094825ddc7564191f23979c08ab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797076851-gf71995/amp-linux-arm64"
      sha256 "e2838248c6dfc48528945ec9442a66af8b503d8a6ad812a6dcd1be64bf550890"
    else
      url "https://static.ampcode.com/cli/0.0.1797076851-gf71995/amp-linux-x64"
      sha256 "720e5470fdb7a2cd2a87b36807503357f19d1e0b401d28fd4cd1d2ff784ae133"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
