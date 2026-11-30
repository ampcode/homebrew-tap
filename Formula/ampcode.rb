class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796040048-g9c8218"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796040048-g9c8218/amp-darwin-arm64"
      sha256 "7ec5e4e0237b2f1f699b05f8354f744a770109b7bdb586329e05686503cba05a"
    else
      url "https://static.ampcode.com/cli/0.0.1796040048-g9c8218/amp-darwin-x64"
      sha256 "653afdec5cf49d237008d084b8533123b7cb54740bff8921951a8fa6ada524e8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796040048-g9c8218/amp-linux-arm64"
      sha256 "edf8c4135325d1b1835384118442aac67269c0d78f8a07f1f2af3baa3c5b0b13"
    else
      url "https://static.ampcode.com/cli/0.0.1796040048-g9c8218/amp-linux-x64"
      sha256 "858ef125842c21b68d4e01ca7682dfea650e23d0bc05036d143f01c913d21f7b"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
