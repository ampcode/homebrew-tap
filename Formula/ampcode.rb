class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796688056-g082d31"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796688056-g082d31/amp-darwin-arm64"
      sha256 "6905c4dc37e2a33fb280c240790f11dfcd37eb95a895a8cdcd05492e3b33b3a3"
    else
      url "https://static.ampcode.com/cli/0.0.1796688056-g082d31/amp-darwin-x64"
      sha256 "6dd301dd35662f161cf109593429919a498dceda1417312e2193cc9925138140"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796688056-g082d31/amp-linux-arm64"
      sha256 "81c3d88355f4929f123cb2f328e70d8d250920e49a282c66e16f958485254db6"
    else
      url "https://static.ampcode.com/cli/0.0.1796688056-g082d31/amp-linux-x64"
      sha256 "1d28cbe9e097a2ca4d47ccb79fa5a6b7496a342b3830018c93cfa7dbf29b269b"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
