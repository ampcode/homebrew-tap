class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798243262-g8aed29"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798243262-g8aed29/amp-darwin-arm64"
      sha256 "e45a6c7db4c8a2fec7fd8196cd9cb4eddf2547ce8d5391995f58860063314fa0"
    else
      url "https://static.ampcode.com/cli/0.0.1798243262-g8aed29/amp-darwin-x64"
      sha256 "5e9993d162e96bc17481516e59d506dfc09e8b16a0c92765b648da9a2d8f7d5b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798243262-g8aed29/amp-linux-arm64"
      sha256 "8f2741c21a0eadeaeeea1fac4cbdeb6032896cf290c554fb42f4d85af0294912"
    else
      url "https://static.ampcode.com/cli/0.0.1798243262-g8aed29/amp-linux-x64"
      sha256 "f1001fa0f9ab2107db1a46c20a045028c48ea27a0ef9b4dabf0b57496387a245"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
