class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796112057-gd1f0c7"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796112057-gd1f0c7/amp-darwin-arm64"
      sha256 "549289e458af4d5dc46c06994a0e8a5651ab7d7a298a3d43b5ba960d0754e249"
    else
      url "https://static.ampcode.com/cli/0.0.1796112057-gd1f0c7/amp-darwin-x64"
      sha256 "5109ccfe295292cda4ba9e129de2b2494b9bd574096055691817fb61482f94a4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796112057-gd1f0c7/amp-linux-arm64"
      sha256 "d9e605d61c057c18fb0e82154605ef6cae2ab1417c24d07ca64b001611ada6e6"
    else
      url "https://static.ampcode.com/cli/0.0.1796112057-gd1f0c7/amp-linux-x64"
      sha256 "0dd5d9cbd3fec43db84e43737c8ac63139bdf0d81cfae470f1e70a80c4e3116f"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
