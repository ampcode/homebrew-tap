class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796659234-g42aed8"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796659234-g42aed8/amp-darwin-arm64"
      sha256 "f303d3b58988d2bc143e6481129cbd5da8a4b2e666847da0a68584e28d22c19c"
    else
      url "https://static.ampcode.com/cli/0.0.1796659234-g42aed8/amp-darwin-x64"
      sha256 "2a788240d4072ebc70f442a763435b1dd21e4a14cc53ad028783c1d5520d63d2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796659234-g42aed8/amp-linux-arm64"
      sha256 "374e8a733eded8be27009d45fcacd2addfd23f6ee967cb087092d14234d85947"
    else
      url "https://static.ampcode.com/cli/0.0.1796659234-g42aed8/amp-linux-x64"
      sha256 "d506bb0811d339d2c76aa4e8f11a50b40fa288772e68c62a3f6e4a89819cd97d"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
