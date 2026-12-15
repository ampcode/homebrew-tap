class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797292858-g09cb5e"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797292858-g09cb5e/amp-darwin-arm64"
      sha256 "061c6ddb6b52be7aa0fed38cd01e30202ec432cc4a8d31df539e1b7066233b1c"
    else
      url "https://static.ampcode.com/cli/0.0.1797292858-g09cb5e/amp-darwin-x64"
      sha256 "5738035f187a187547f2e5c9880531658227b5c1b4c19bc02c6614733d07afbd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797292858-g09cb5e/amp-linux-arm64"
      sha256 "06498414c8cafb452af6c57ca2c11a448ac047b5cf86c7a4cedcce655375f173"
    else
      url "https://static.ampcode.com/cli/0.0.1797292858-g09cb5e/amp-linux-x64"
      sha256 "f62e682cf5b96c3ea923ee0dc2089e11587a67996b99314998ccb1c5b85c8cf0"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
