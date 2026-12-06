class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796558439-gea6091"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796558439-gea6091/amp-darwin-arm64"
      sha256 "92b95090003e088fd681d76f152e9b158ca005685eba8a7b9961b376764071ad"
    else
      url "https://static.ampcode.com/cli/0.0.1796558439-gea6091/amp-darwin-x64"
      sha256 "b0d05b4a2aba0678ef4b1174e535386017c9b9c678c9a31183d9c1540ca3bc01"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796558439-gea6091/amp-linux-arm64"
      sha256 "72d7a2c600e6a9431052db0a633d6a7c4309093560c9ea80b6d96ed80ce53399"
    else
      url "https://static.ampcode.com/cli/0.0.1796558439-gea6091/amp-linux-x64"
      sha256 "539b645cc08d9b74a58e49cd78565467124b70aa0d72c7e788b764bbaf285703"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
