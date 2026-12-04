class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796389827-ge331e4"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796389827-ge331e4/amp-darwin-arm64"
      sha256 "8f6facb53b459afacc85072d9a9f6ed1c88966209d61b77985bc7eb91e50ae00"
    else
      url "https://static.ampcode.com/cli/0.0.1796389827-ge331e4/amp-darwin-x64"
      sha256 "c677b6cef64957323a31403be04d09d5fe6c9c9c9e837e29d4e8a2d0f1e5ef0d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796389827-ge331e4/amp-linux-arm64"
      sha256 "6a95b4b52b6d9f84ac41b0ca3ba9357ea01b15c815c3c2175a4c9b6990fe6e3d"
    else
      url "https://static.ampcode.com/cli/0.0.1796389827-ge331e4/amp-linux-x64"
      sha256 "7f68acb458cc9912b5d3030d6a7e3fac185b4db1117f673a823d98ba0440b016"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
