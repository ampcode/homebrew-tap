class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796745649-g55d1ec"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796745649-g55d1ec/amp-darwin-arm64"
      sha256 "6f8879040d8f740bfc4f17f29224802a39bf22e1a5fe4e48dbb033b138043152"
    else
      url "https://static.ampcode.com/cli/0.0.1796745649-g55d1ec/amp-darwin-x64"
      sha256 "d7f2e851de7e162b899a7687b9ebc63d6269ac15c021686fbdcb4362f30b72e8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796745649-g55d1ec/amp-linux-arm64"
      sha256 "6157841409fb35a5b1eaccf6c23a2fa7adae2aa71d40c8a431f9cfee4b0ab0ea"
    else
      url "https://static.ampcode.com/cli/0.0.1796745649-g55d1ec/amp-linux-x64"
      sha256 "48b4002b4810b935463277add627007441d35258e65379dfa01922ca93e1d695"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
