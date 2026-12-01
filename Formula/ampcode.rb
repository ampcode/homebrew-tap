class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796126448-gd31b65"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796126448-gd31b65/amp-darwin-arm64"
      sha256 "23d2f917791e685cde3fdafac1fcc4b60107c51577c450b1234f1c1f2c10a7be"
    else
      url "https://static.ampcode.com/cli/0.0.1796126448-gd31b65/amp-darwin-x64"
      sha256 "7b5a0c3443b1cad75ea8cbe49dbff520d809d903c4650c2c7e7fee4f3b1b02a3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796126448-gd31b65/amp-linux-arm64"
      sha256 "2877c11e940c02d58969f87acc45ac533e2e274ab37ee9a16c42bb4fc60836c6"
    else
      url "https://static.ampcode.com/cli/0.0.1796126448-gd31b65/amp-linux-x64"
      sha256 "7a1edec015b543243d776e5842f87e38fbbd0fa605812144392700c03e31bd85"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
