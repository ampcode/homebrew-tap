class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798473648-geae7ef"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798473648-geae7ef/amp-darwin-arm64"
      sha256 "0f50753142e1335335ff9ebc5a5a515fe16a8d31e2ae5b4fa74fe53ce1d45447"
    else
      url "https://static.ampcode.com/cli/0.0.1798473648-geae7ef/amp-darwin-x64"
      sha256 "472651d56074dc73c97082f4d44021a8adae5e02746878ebc23a0dcb08be4bf0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798473648-geae7ef/amp-linux-arm64"
      sha256 "be80e0e935e7d76aea777abaa292b474a76df6588e6189ed5d0dfd909d2a20a7"
    else
      url "https://static.ampcode.com/cli/0.0.1798473648-geae7ef/amp-linux-x64"
      sha256 "87a840c8e2d6666b99f5cc454d71e6d945959d4ec573dfdcb9c77e88b48d64dc"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
