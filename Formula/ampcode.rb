class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798315240-gb69fa5"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798315240-gb69fa5/amp-darwin-arm64"
      sha256 "ba498fb7fa36b7987ac1165434efde5ff524f983c0c00e07a61bb87c6b9c49b7"
    else
      url "https://static.ampcode.com/cli/0.0.1798315240-gb69fa5/amp-darwin-x64"
      sha256 "2ce5023093f714ea2341914501b1e68c0d68bb9fb3fb03be311f00216aa91b71"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798315240-gb69fa5/amp-linux-arm64"
      sha256 "2078a0807af24eb4d0e712055e8652d7f4f240e1eabc7795efc22cf099bccbdc"
    else
      url "https://static.ampcode.com/cli/0.0.1798315240-gb69fa5/amp-linux-x64"
      sha256 "a62509b95544e285d6471a1ef0b536858a97015cd58221585df38c2059cfea7e"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
