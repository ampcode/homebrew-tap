class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797724867-g879111"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797724867-g879111/amp-darwin-arm64"
      sha256 "5ddab76c54c52f0a572ad813d988cb01281a3259ebfb0669edc507a5f5a4add5"
    else
      url "https://static.ampcode.com/cli/0.0.1797724867-g879111/amp-darwin-x64"
      sha256 "69bd398c649c98d0ac5ac2da83584aa6b805fc0fe64c81d96e29d79901dbd9bd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797724867-g879111/amp-linux-arm64"
      sha256 "8aa2734b1b7f60db51ac21b7239a58904b11af0847e51aa6df648922b2c68b81"
    else
      url "https://static.ampcode.com/cli/0.0.1797724867-g879111/amp-linux-x64"
      sha256 "c3bd5563b0c50509b1795b8fa65b55fa8ddc002ffd041f4b0a56dcdb76143e13"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
