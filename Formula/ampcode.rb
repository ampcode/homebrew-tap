class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797321638-gbd5d08"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797321638-gbd5d08/amp-darwin-arm64"
      sha256 "cfaafc70e427fbfdafc319e318b941dd151cccfde05064b0bf3cfed2d93a75f1"
    else
      url "https://static.ampcode.com/cli/0.0.1797321638-gbd5d08/amp-darwin-x64"
      sha256 "b19039c6069021a7d5163d43444763f2774865e86baa99d326bea3906434d40b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797321638-gbd5d08/amp-linux-arm64"
      sha256 "8db96834d13022927369dd0ac868542ddbb461de239a53307f5763c3adae5a7e"
    else
      url "https://static.ampcode.com/cli/0.0.1797321638-gbd5d08/amp-linux-x64"
      sha256 "31415a4f6c0cbe7dca64354f05522fd3394aa146bf2d7e26af76abff0cbc5275"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
