class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797393636-g379582"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797393636-g379582/amp-darwin-arm64"
      sha256 "d0cc664609e509cfc1cddef7286983790ee99c28b3515feac9450f7980c839f8"
    else
      url "https://static.ampcode.com/cli/0.0.1797393636-g379582/amp-darwin-x64"
      sha256 "9f48babff358ecd599a83264aae44f0710769173c5d1cf694e92c01fee6fa6a8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797393636-g379582/amp-linux-arm64"
      sha256 "b148386f7edcaf1205d4d2c28d4f6b229ca30b7c5cba40c3b9417a45dad4598a"
    else
      url "https://static.ampcode.com/cli/0.0.1797393636-g379582/amp-linux-x64"
      sha256 "175b6c17d99cfc78a849d0f6e83d443da5ce1ab4733a49b3d4bb475bde73f9f0"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
