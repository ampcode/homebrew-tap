class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796673638-g9f6950"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796673638-g9f6950/amp-darwin-arm64"
      sha256 "efb0959645313c0c576a0b2c838c2818e0283c70b8c28d21b39740eb31988c0d"
    else
      url "https://static.ampcode.com/cli/0.0.1796673638-g9f6950/amp-darwin-x64"
      sha256 "aaf434b7623304bc99a5c57f09acd45f42d5120a75e1b3739b243cf7f38bf20e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796673638-g9f6950/amp-linux-arm64"
      sha256 "b36b29d45e41727f717e3fdac17be43df71908430f20b62307d8178b0d830a54"
    else
      url "https://static.ampcode.com/cli/0.0.1796673638-g9f6950/amp-linux-x64"
      sha256 "2417693f2a7cc2ff0adc606cc3e19e056f689a42acb1adafdbc9640f99e07a01"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
