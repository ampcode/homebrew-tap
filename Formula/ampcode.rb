class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798862442-gad6b5a"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798862442-gad6b5a/amp-darwin-arm64"
      sha256 "0ce7369952cf37fe5a474d9dfbb1a9b1efafd9cf9de353abca70ad24571debca"
    else
      url "https://static.ampcode.com/cli/0.0.1798862442-gad6b5a/amp-darwin-x64"
      sha256 "a28b4c4aa569a6933a2a68746cdf568bf7af82a1ae1cccbdd6ebee8dca6e29dd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798862442-gad6b5a/amp-linux-arm64"
      sha256 "e2901609879c307818efade3534fc7519163b2a4c6a4bd768bf7702f87071856"
    else
      url "https://static.ampcode.com/cli/0.0.1798862442-gad6b5a/amp-linux-x64"
      sha256 "5559072f9b90ebfd5e8eb00922f996dae4dc4743918c653ac234e4a8cf2735f2"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
