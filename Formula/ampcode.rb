class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797825651-g2605db"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797825651-g2605db/amp-darwin-arm64"
      sha256 "fa254cd3adcbe20706742eb5203427a5f3d1bac6b1eb12ce3f41c19f36c253f3"
    else
      url "https://static.ampcode.com/cli/0.0.1797825651-g2605db/amp-darwin-x64"
      sha256 "b6c0f728552b4ae83d2d2bb80a7b02f1265dcf7f3427519bcf2440df06333525"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797825651-g2605db/amp-linux-arm64"
      sha256 "f6df1b2a63fe31e42af3d7385f6e82be1442ae69f725cc772d8a45d7296ab7df"
    else
      url "https://static.ampcode.com/cli/0.0.1797825651-g2605db/amp-linux-x64"
      sha256 "e556dc677a47c3b453741d661b46b3a328626708048f1973b125d279b7bf2d3b"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
