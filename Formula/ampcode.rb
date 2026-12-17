class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797508834-gd564a8"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797508834-gd564a8/amp-darwin-arm64"
      sha256 "41274bac47c3254da122f95f04586d53c08e0f99b4eda862ae08d932e007854c"
    else
      url "https://static.ampcode.com/cli/0.0.1797508834-gd564a8/amp-darwin-x64"
      sha256 "a1a154e97f621ceaa53a55d4fd8157921d966af11cf1f982586fda2c2d3fd072"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797508834-gd564a8/amp-linux-arm64"
      sha256 "5cef81fe9bd5f690a3385c323a0d8f5c42d7ea155e7fb35d3871e9991dd355e3"
    else
      url "https://static.ampcode.com/cli/0.0.1797508834-gd564a8/amp-linux-x64"
      sha256 "e74f9681c345c11c8a8cd3342d938182c327672667eadf2b3265bd3d7075bb25"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
