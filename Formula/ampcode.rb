class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798012850-g854f0b"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798012850-g854f0b/amp-darwin-arm64"
      sha256 "974c8ae7624176a8c4c7a95f1d11ada99809a07c5802c5cc8c2a6112324bfce3"
    else
      url "https://static.ampcode.com/cli/0.0.1798012850-g854f0b/amp-darwin-x64"
      sha256 "20d10ecef7f7ec4963833ee71e8d8a23680cfff62c16e533e99f43068670ee29"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798012850-g854f0b/amp-linux-arm64"
      sha256 "f56179b938fa17047e6da64899ce41aacd9cf582c76f47d37d37859cba32394f"
    else
      url "https://static.ampcode.com/cli/0.0.1798012850-g854f0b/amp-linux-x64"
      sha256 "89d91ac20cca44b3d853f89f112cf76f3cd0fca884930e9445595885f1da6c10"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
