class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796976049-g67bbf6"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796976049-g67bbf6/amp-darwin-arm64"
      sha256 "fffb7a132704043e3fa6c1548ffc2414472848a44b83e30676b2333ac979a28b"
    else
      url "https://static.ampcode.com/cli/0.0.1796976049-g67bbf6/amp-darwin-x64"
      sha256 "fd4e3ea84387d0f1298f62a8aa6c12b0d40732da2b1307eba754e4ad975ed124"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796976049-g67bbf6/amp-linux-arm64"
      sha256 "21c9e9b6f29ad6114f5ccc155260b00ca0e776431c39cda028d83c39aa49ec30"
    else
      url "https://static.ampcode.com/cli/0.0.1796976049-g67bbf6/amp-linux-x64"
      sha256 "272f34d307d2b1473c1ee2390d74076b296de7c06bf584d2cdd27d191d256135"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
