class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798603250-g39e867"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798603250-g39e867/amp-darwin-arm64"
      sha256 "77a4f086c93dbc7571707c2e776307216321343308e03f9c44d43f107a1eebf0"
    else
      url "https://static.ampcode.com/cli/0.0.1798603250-g39e867/amp-darwin-x64"
      sha256 "c51a30e4f80b0f42432711cbb167f7dc2fe9f3632b39d0cac4d323db43cb50ff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798603250-g39e867/amp-linux-arm64"
      sha256 "d4c4ed75149e852199f85f1090e32e683f49a3b81c7271a55b27b6cf7415d28a"
    else
      url "https://static.ampcode.com/cli/0.0.1798603250-g39e867/amp-linux-x64"
      sha256 "95dfa98505f50a6637b8cd1a169e88591fe18a650dc7104bc47da1174e36ace5"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
