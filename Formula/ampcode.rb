class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796803249-g6eb372"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796803249-g6eb372/amp-darwin-arm64"
      sha256 "25a3bf9a0a0ffaefbe8370dc7a4d00f141e76d4ac8f234bcfb82729772b3a7b3"
    else
      url "https://static.ampcode.com/cli/0.0.1796803249-g6eb372/amp-darwin-x64"
      sha256 "85db7b1e307c66d0dd8674bb2bc09d76217afd7232a028e4141860ea4d2365e9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796803249-g6eb372/amp-linux-arm64"
      sha256 "01b5a8ca81e0b5b4ee236da1518c97197a9ea7ba0905674edd097e7cd6291837"
    else
      url "https://static.ampcode.com/cli/0.0.1796803249-g6eb372/amp-linux-x64"
      sha256 "c62d2fce51664fd39bcdae7ba29da5dacd0f68d902057fb3fd2fc2ae5576a8b6"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
