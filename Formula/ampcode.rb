class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796212853-g1b567c"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796212853-g1b567c/amp-darwin-arm64"
      sha256 "5887f58ccd15f22e48bacf4ec0b759e5a62b780c27a9944e8be0c6ffcb5fe61e"
    else
      url "https://static.ampcode.com/cli/0.0.1796212853-g1b567c/amp-darwin-x64"
      sha256 "7c0b0855e074a045e71ea928f76f6dc3cc27f5ddf3d8558b22de3c25d1babb10"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796212853-g1b567c/amp-linux-arm64"
      sha256 "f2245b1d4c6e9428f57e15f4d0be55da82b10f31070013bfe53c082662a0d2ee"
    else
      url "https://static.ampcode.com/cli/0.0.1796212853-g1b567c/amp-linux-x64"
      sha256 "40997aad1f3126427d2022cad36cc5ca5dd111426d504ab6d043dcf285cfdceb"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
