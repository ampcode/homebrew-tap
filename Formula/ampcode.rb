class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796256079-g50c8f0"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796256079-g50c8f0/amp-darwin-arm64"
      sha256 "ced2c772dac49ef81e07f48fcf0802aea66b78888acb547324ada4e63080b6e4"
    else
      url "https://static.ampcode.com/cli/0.0.1796256079-g50c8f0/amp-darwin-x64"
      sha256 "fc6d3f02c5033aefc021803fd9d464d686a0743284826c7d5c71be52823bc69b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796256079-g50c8f0/amp-linux-arm64"
      sha256 "d1449336ab35b7252af5519debb0ea4be5cabdd2b24491129180bd2799c4e7ea"
    else
      url "https://static.ampcode.com/cli/0.0.1796256079-g50c8f0/amp-linux-x64"
      sha256 "d8e6b93efe80f9fb17f17e2f1aee77bff51b83cc7ca7723c8243434860e44c00"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
