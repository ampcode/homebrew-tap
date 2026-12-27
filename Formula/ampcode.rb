class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798344042-g4c85a9"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798344042-g4c85a9/amp-darwin-arm64"
      sha256 "231f644e367d994cabd4faaa887b66077109893d7525ca32c2f63c7dc0ec234a"
    else
      url "https://static.ampcode.com/cli/0.0.1798344042-g4c85a9/amp-darwin-x64"
      sha256 "c1e8a50228ec5ac17ece0d5ec1447da8d2dc813fb77251d76e0c5c834f6885e0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798344042-g4c85a9/amp-linux-arm64"
      sha256 "4e1cdc4a3e56027957b3435cb89962008a62487293889e04ec3c12832ef530b8"
    else
      url "https://static.ampcode.com/cli/0.0.1798344042-g4c85a9/amp-linux-x64"
      sha256 "2fca44283a528287321344f7102de421a59820e3a203f7e6c5f70a5cde9976ae"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
