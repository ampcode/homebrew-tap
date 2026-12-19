class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797652851-gf8f5ab"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797652851-gf8f5ab/amp-darwin-arm64"
      sha256 "8322d696471ecb67202e5083f562362e4d8bd4cfe2cfa995c72f4a0c65f813ac"
    else
      url "https://static.ampcode.com/cli/0.0.1797652851-gf8f5ab/amp-darwin-x64"
      sha256 "8357114501636a1021d5699e44274e8f37ed0c867d994fe73dc32869a4105cee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797652851-gf8f5ab/amp-linux-arm64"
      sha256 "0b00d353a4ea9ffbfe5fa90dbe3e10f5e6174490eb65afc1752f9c56ea199f7e"
    else
      url "https://static.ampcode.com/cli/0.0.1797652851-gf8f5ab/amp-linux-x64"
      sha256 "0805b940d766a97b5acc37537271eef2802595d6e0c43c8340408cb8acb64f57"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
