class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797480046-g232365"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797480046-g232365/amp-darwin-arm64"
      sha256 "d3671ae0c07fb51e6d07475d90d5d25281ecde98c3cf1f3ff8d4bab209ca118f"
    else
      url "https://static.ampcode.com/cli/0.0.1797480046-g232365/amp-darwin-x64"
      sha256 "84d4304720ad053c6e883dc4ded6a97fee0a5c74044bc893d1f339626a1ed12b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797480046-g232365/amp-linux-arm64"
      sha256 "d4852ac0b4675a82bb4571712d2c7b74bca9d16719414e097c983d0478aef56e"
    else
      url "https://static.ampcode.com/cli/0.0.1797480046-g232365/amp-linux-x64"
      sha256 "75bed2f6a9a3f3261e9c458ac8475050ae76b6bb1068859f77897daefe94b27b"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
