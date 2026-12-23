class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798041645-g10a51e"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798041645-g10a51e/amp-darwin-arm64"
      sha256 "fca8eddcaac0f5dac45b2939f03c211adcd6237ad173d3116399c4a9363b24e6"
    else
      url "https://static.ampcode.com/cli/0.0.1798041645-g10a51e/amp-darwin-x64"
      sha256 "bce99cf717ab4c56e5ad3d231e962793c9375db273509473697a981bc8c18004"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798041645-g10a51e/amp-linux-arm64"
      sha256 "e6421d483459cf4338c926860e487102b31b4158045f1bf6b76afa87a918a1ce"
    else
      url "https://static.ampcode.com/cli/0.0.1798041645-g10a51e/amp-linux-x64"
      sha256 "538ee2428737cb5ea0c84880c765676773a2bb0a31b66f0da78871bd6920e28e"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
