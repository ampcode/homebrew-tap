class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797577780-g1837fb"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797577780-g1837fb/amp-darwin-arm64"
      sha256 "82d79ecee53f48a7ee1edf254aa406ef9d5039a8057d571fb360f2081db0e92e"
    else
      url "https://static.ampcode.com/cli/0.0.1797577780-g1837fb/amp-darwin-x64"
      sha256 "e14b4bd13f30b7a8d80813f60cd0a777dc03961d47bc6440e234403753bbdaf1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797577780-g1837fb/amp-linux-arm64"
      sha256 "a6154b19a91fbc46b83becc21e92fdd9e4b137cd54ef655135acf9aa7b20e7a6"
    else
      url "https://static.ampcode.com/cli/0.0.1797577780-g1837fb/amp-linux-x64"
      sha256 "8a0ba19b547251e121fc4108acd311825be9b96088aa3fcd823f49c6b4caffd9"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
