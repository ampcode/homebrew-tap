class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797523251-g6f595b"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797523251-g6f595b/amp-darwin-arm64"
      sha256 "e5a58201e0458c6654e401c476cb2c136956408fca40d098884a94bde8b119b1"
    else
      url "https://static.ampcode.com/cli/0.0.1797523251-g6f595b/amp-darwin-x64"
      sha256 "4cffa8068677f5699e6529a461cf41ddd8a27142c06b8dbb5faa302775516e28"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797523251-g6f595b/amp-linux-arm64"
      sha256 "c90a5cfe78766071f3d00e9f9e942ec393d588004aeb784a220e72db9918c778"
    else
      url "https://static.ampcode.com/cli/0.0.1797523251-g6f595b/amp-linux-x64"
      sha256 "7e6700759f6fba29e5a7b781caadf20d02941ce07b58e16ef3ed8aadf3551ca3"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
