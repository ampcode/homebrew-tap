class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796572840-gea6091"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796572840-gea6091/amp-darwin-arm64"
      sha256 "d3d2e354d32282a2fd36cca585a97483ca717784e3920482fe98975a6507e067"
    else
      url "https://static.ampcode.com/cli/0.0.1796572840-gea6091/amp-darwin-x64"
      sha256 "5c76136591a74ec7ef50289d550dbb47aff26a9be43c5b83d78ec9b6a6077da7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796572840-gea6091/amp-linux-arm64"
      sha256 "1b6c4924b897a4cf136d2e8a167952e0b2ab11d3f9d28bcb4e53c2700c9bc76f"
    else
      url "https://static.ampcode.com/cli/0.0.1796572840-gea6091/amp-linux-x64"
      sha256 "54a1fdae195fd2b5ef0725153d6a323ae0d9262c216a306573686db9dabccaa8"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
