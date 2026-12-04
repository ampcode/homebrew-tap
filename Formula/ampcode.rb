class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796400035-g428e2c"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796400035-g428e2c/amp-darwin-arm64"
      sha256 "3a0e8d172eee0d0bb0006fd2fb5dc96e8f7dbf9384ac46a1455e0d2c4389ac7c"
    else
      url "https://static.ampcode.com/cli/0.0.1796400035-g428e2c/amp-darwin-x64"
      sha256 "35f2659d13c967812fea1f9448de27a7852686007a05a497266c001605e6f2ac"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796400035-g428e2c/amp-linux-arm64"
      sha256 "889b7580825f5500c8fd53438ff86e2a1c7ff6eb88061c4639388daf5e91d48e"
    else
      url "https://static.ampcode.com/cli/0.0.1796400035-g428e2c/amp-linux-x64"
      sha256 "fa515c2bbed640588c6f2c8b1a4c0288eb9fe05b7b9aeb4dab55a9c57a97c0d1"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
