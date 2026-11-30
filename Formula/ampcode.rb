class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796011237-g7f4fa4"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796011237-g7f4fa4/amp-darwin-arm64"
      sha256 "3651bb5803f8ecdf39c846be19a879adcd5d83e26c58cd1dc00aad6a248cca0e"
    else
      url "https://static.ampcode.com/cli/0.0.1796011237-g7f4fa4/amp-darwin-x64"
      sha256 "f26f1278de92192fa6e1c0edb77cf06b8234dbe25c88983ecb7179da15e5e204"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796011237-g7f4fa4/amp-linux-arm64"
      sha256 "cdc4f61496f166ad75bc70c3d1036bcda6577c710b1d194c4c7e67c0f3eadec1"
    else
      url "https://static.ampcode.com/cli/0.0.1796011237-g7f4fa4/amp-linux-x64"
      sha256 "25f0337d3f8278aa8e2b58c08dd56647704c95d1cce81ea1b5c01505c0d56c26"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
