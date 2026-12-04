class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796385654-gf7b298"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796385654-gf7b298/amp-darwin-arm64"
      sha256 "459a4a9a83104cd1d0979c48460f6bc3827b44c86be8ca69559f66d105fdf543"
    else
      url "https://static.ampcode.com/cli/0.0.1796385654-gf7b298/amp-darwin-x64"
      sha256 "01fa9e016c1cc2ba3b2b5ddba9bb77740b9f2b9e5f8d538f611ea5a5309f6612"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796385654-gf7b298/amp-linux-arm64"
      sha256 "4fef61a10f0baec02adccc00054d1cfaeabd5787fca5bd23ec2c3017423873f8"
    else
      url "https://static.ampcode.com/cli/0.0.1796385654-gf7b298/amp-linux-x64"
      sha256 "90aad1aada2c140abddc7ce49ec851a3e9aa32db59f1a49da2b55559162d609d"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
