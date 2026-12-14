class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797264054-g4f961c"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797264054-g4f961c/amp-darwin-arm64"
      sha256 "9817878d4503f603f4cdaed88e33178a9a5f1ac0fc8dac7c195bd9da5145677a"
    else
      url "https://static.ampcode.com/cli/0.0.1797264054-g4f961c/amp-darwin-x64"
      sha256 "94f0dbb2c360322e3b14364c4482b9df7ab19028ae853ed35532b124970c8a54"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797264054-g4f961c/amp-linux-arm64"
      sha256 "62b078138f71ab5590cefa70ac2c432873ad35d4709e588353d1bc75fdd54f4b"
    else
      url "https://static.ampcode.com/cli/0.0.1797264054-g4f961c/amp-linux-x64"
      sha256 "9c5bbb94e0bcded1a6be9b65261ec8c06f6265e36f9b083a155a2dc67768edf6"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
