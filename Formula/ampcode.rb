class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797604411-g4b439d"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797604411-g4b439d/amp-darwin-arm64"
      sha256 "2a3f386c2264246c878568d5404e6cfa2f5fc412ec5533ee59d93e7711fc1562"
    else
      url "https://static.ampcode.com/cli/0.0.1797604411-g4b439d/amp-darwin-x64"
      sha256 "c1a411de7c75ea2d06ce2f3c0e7746636a9ac8d712c76b00761612014fb33b60"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797604411-g4b439d/amp-linux-arm64"
      sha256 "b6e8c0b85b3e25e4016b19c5a4eca8e21707822c24193f3b373973700bfc09a0"
    else
      url "https://static.ampcode.com/cli/0.0.1797604411-g4b439d/amp-linux-x64"
      sha256 "9878953e76bb134f824b3e9d874d8d66457e63cc53ab146e4c7d2595b35625cf"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
