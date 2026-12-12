class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797060675-gedc070"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797060675-gedc070/amp-darwin-arm64"
      sha256 "0211d3ba98e1ea35ede6f230b7f58550bb7d669aa124901a30d50644349b44a0"
    else
      url "https://static.ampcode.com/cli/0.0.1797060675-gedc070/amp-darwin-x64"
      sha256 "087a0c76f07cc845b3fbf648c45fb3740f09e2c5d64706af82ffdcb01cc776dd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797060675-gedc070/amp-linux-arm64"
      sha256 "9360ae731e53e8a046437fe3004b2a2f7de208816cf6381bb7949dd737bcf6e2"
    else
      url "https://static.ampcode.com/cli/0.0.1797060675-gedc070/amp-linux-x64"
      sha256 "a6290309dc0f6296fc4ef3dce2f39bc978ae77168c4fe9752bb606598dd6c0ef"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
