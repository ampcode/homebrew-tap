class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797220838-ge3d90f"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797220838-ge3d90f/amp-darwin-arm64"
      sha256 "98237e7ccedba5dedf80879c3a25851aecf0507def9509202d32e22aa27f768c"
    else
      url "https://static.ampcode.com/cli/0.0.1797220838-ge3d90f/amp-darwin-x64"
      sha256 "ea88f91a5daa094a8922b4734c0e52077f33616b7b30ead0200c195627fb3e2c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797220838-ge3d90f/amp-linux-arm64"
      sha256 "5c34b862f7b1c160cb0e1c0f789692a04496357021593afb773da5bbd4abf983"
    else
      url "https://static.ampcode.com/cli/0.0.1797220838-ge3d90f/amp-linux-x64"
      sha256 "5c948b32667afd0d2d6223f1a53e1864c133aaac1e567aad25f74231ed0b266c"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
