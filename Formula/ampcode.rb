class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797595243-gf5e5f3"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797595243-gf5e5f3/amp-darwin-arm64"
      sha256 "21feef83d66ec5f56fbcbda25dd82f5638cc12696b97c54522ceb7118cd25a8c"
    else
      url "https://static.ampcode.com/cli/0.0.1797595243-gf5e5f3/amp-darwin-x64"
      sha256 "7882352c19af5c818f14731e1ca17985c54cc9b0317914d99d532a1e0740afb6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797595243-gf5e5f3/amp-linux-arm64"
      sha256 "2ebab6ec778e5504423bd975067d14fe6a8ec6ae6934e109292ca2ce7e9792dd"
    else
      url "https://static.ampcode.com/cli/0.0.1797595243-gf5e5f3/amp-linux-x64"
      sha256 "d0341164d4c2c160a37fc51bc8901f4a2f8ef113ac51c8b20ec0bdfff07a9803"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
