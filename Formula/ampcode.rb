class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796846449-g2113da"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796846449-g2113da/amp-darwin-arm64"
      sha256 "9fa86d800c783a0863cf040e0c1978ae0c5bd2b005b8b72432da5a3ceeb24865"
    else
      url "https://static.ampcode.com/cli/0.0.1796846449-g2113da/amp-darwin-x64"
      sha256 "137d1904be82c7a9ca16bf52bf3877eab2475a86a5c65ff36526a69098cfa426"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796846449-g2113da/amp-linux-arm64"
      sha256 "5ec6125f18f8a1fd2a120e77e83eafe9c942b0f42fcabee8019b0f72719e5e9e"
    else
      url "https://static.ampcode.com/cli/0.0.1796846449-g2113da/amp-linux-x64"
      sha256 "d9222c8c92147e5aff46757710962c6977daa64abc8da4fdb082b6d1e0b8440a"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
