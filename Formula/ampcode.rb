class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796875240-gbd3d43"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796875240-gbd3d43/amp-darwin-arm64"
      sha256 "3a1bbc149c20c4393bf094b345fa6908e1ac60809bd5cf72338eaf61d5fb9c18"
    else
      url "https://static.ampcode.com/cli/0.0.1796875240-gbd3d43/amp-darwin-x64"
      sha256 "2785ecfeba6ec200f175678910ead050bd67c936a4e8e53cae5fd04ceda0b619"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796875240-gbd3d43/amp-linux-arm64"
      sha256 "ffef76b3eea9ab496caca9871a0ccf694520f2e6e1a0e7d119d7917c6880d5ad"
    else
      url "https://static.ampcode.com/cli/0.0.1796875240-gbd3d43/amp-linux-x64"
      sha256 "36bc023c9663d244aa0d54056113e1ce1646f8a5583b6f986db2626396a89360"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
