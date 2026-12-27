class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798387238-g7f29fe"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798387238-g7f29fe/amp-darwin-arm64"
      sha256 "73f05e4e3cc23b477f1df393449627906bc4de4696614a0a2d9c0ba58fd64fff"
    else
      url "https://static.ampcode.com/cli/0.0.1798387238-g7f29fe/amp-darwin-x64"
      sha256 "0a6a701e0eb8b85afa9c52b44be057583f6e10d71f96165f2024061b8f33ebbb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798387238-g7f29fe/amp-linux-arm64"
      sha256 "788618cfea4d8309ee21c971ec400b5d63e7bccc873e43137cb7555072e7f435"
    else
      url "https://static.ampcode.com/cli/0.0.1798387238-g7f29fe/amp-linux-x64"
      sha256 "0158bb9423514b61bce4bcab9d28b313e0ee53e91470171ecd5b4a7ab835e81b"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
