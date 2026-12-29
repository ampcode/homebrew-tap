class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798574443-g31ef3f"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798574443-g31ef3f/amp-darwin-arm64"
      sha256 "27947a82607919f6e4e70350c7095178700e2b7566a2b6d062b9129f7c3d186c"
    else
      url "https://static.ampcode.com/cli/0.0.1798574443-g31ef3f/amp-darwin-x64"
      sha256 "6f43f2d394ec980e021f77dac2d0b986a77f19013ebbd5a0caa151d9be08800f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798574443-g31ef3f/amp-linux-arm64"
      sha256 "65bed7ac2c61de4ec73d8b4e4438c16f48a7c7fcccf6524efcad7b058d643c48"
    else
      url "https://static.ampcode.com/cli/0.0.1798574443-g31ef3f/amp-linux-x64"
      sha256 "5d5b2543b51a1ee5215ecb39925fc20859f7cf9867d5ecbc1396f1ec2fa8051c"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
