class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1795953644-g1b098e"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1795953644-g1b098e/amp-darwin-arm64"
      sha256 "b2c12790f44654cf6b01738ea1dbcd84868710725cac293fbefce38e0cb1ad31"
    else
      url "https://static.ampcode.com/cli/0.0.1795953644-g1b098e/amp-darwin-x64"
      sha256 "ae40b9830f12a18ba39efc1f668bdd3e3ad5051240a13be16852635994f7a2df"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1795953644-g1b098e/amp-linux-arm64"
      sha256 "1509c474ccdbd58a0119ad1c2d58174d915b04b527b1133971e0479e7fedaec0"
    else
      url "https://static.ampcode.com/cli/0.0.1795953644-g1b098e/amp-linux-x64"
      sha256 "4204cd409d9cb390bbaaa433ddc6b853dd3f8fb6a226419d606a9a8390a7de99"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
