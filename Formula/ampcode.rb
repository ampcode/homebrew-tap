class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798732842-gfcbaad"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798732842-gfcbaad/amp-darwin-arm64"
      sha256 "472fdbd15ad8ce1573d38c379695850013b273b8650e18a1e20d55f04a4ce553"
    else
      url "https://static.ampcode.com/cli/0.0.1798732842-gfcbaad/amp-darwin-x64"
      sha256 "a55e1e8eb6a37e7829be3d6fb0af8223d4d86393e10c8c751a0b10f43ee2ced3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798732842-gfcbaad/amp-linux-arm64"
      sha256 "6b5ec6a6fffd0bdb0489ff603e24894e022ad94e2b2ee825a9106910088c399d"
    else
      url "https://static.ampcode.com/cli/0.0.1798732842-gfcbaad/amp-linux-x64"
      sha256 "c515730ced0045de330edff6d1afea8e543a32b0c9bc6725f05057f154ebba5c"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
