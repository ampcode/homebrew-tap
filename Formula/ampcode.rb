class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796760038-gdea0a0"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796760038-gdea0a0/amp-darwin-arm64"
      sha256 "4b96d61c2206384e4e741eb33986364b7134845863adea5108b63d93c9a4071f"
    else
      url "https://static.ampcode.com/cli/0.0.1796760038-gdea0a0/amp-darwin-x64"
      sha256 "3b6a448952d6edc6f0395d1902c77be9f0c434872928dd14a7c5339584cb3f2a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796760038-gdea0a0/amp-linux-arm64"
      sha256 "da3d4d9bd5b1f06b195a3bad8af5af747389c5b6f8bef7f2b264ee15f4196829"
    else
      url "https://static.ampcode.com/cli/0.0.1796760038-gdea0a0/amp-linux-x64"
      sha256 "01646d0bc10c56de66da702a6f6951eeda302cff5486d6a89f6c1d5bb0d94212"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
