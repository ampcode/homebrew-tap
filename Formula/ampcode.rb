class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796342490-g55dd2c"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796342490-g55dd2c/amp-darwin-arm64"
      sha256 "4d3d76da35f97378e4c43f4e4e70667dbf76dd0c271a95929597e26d61980962"
    else
      url "https://static.ampcode.com/cli/0.0.1796342490-g55dd2c/amp-darwin-x64"
      sha256 "75e3decfc96f21f8f482b994df6f6c0981ce50c49ebe0452ee788872d1561d7e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796342490-g55dd2c/amp-linux-arm64"
      sha256 "18bf7502aab930195645161988d1847ad9bed76965670e0dee9264070ad9858b"
    else
      url "https://static.ampcode.com/cli/0.0.1796342490-g55dd2c/amp-linux-x64"
      sha256 "e99e23fec414f1f83bd82f3b43928c476e81665b0d403c7f8f3c9331f5f4b011"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
