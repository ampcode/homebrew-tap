class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797566446-g47b9bd"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797566446-g47b9bd/amp-darwin-arm64"
      sha256 "b9d471d53d9b8940ddf4265b42a4e620833908d38c8a5e7025bbcdd4a27d3ee5"
    else
      url "https://static.ampcode.com/cli/0.0.1797566446-g47b9bd/amp-darwin-x64"
      sha256 "93d14de4717f9e7d9c320c94d15a502e7700caf3ebb84af91018245bc712a55e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797566446-g47b9bd/amp-linux-arm64"
      sha256 "296a265eeae1489ff5fc8d0f2133c629f6880f1801228b3b556dc7cbb907ba38"
    else
      url "https://static.ampcode.com/cli/0.0.1797566446-g47b9bd/amp-linux-x64"
      sha256 "f4e648c6a1c4d6fc88868c94b8ea314573c4b8b4dac28c7bd9bc9c35b3f46cb7"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
