class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797552066-gd75723"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797552066-gd75723/amp-darwin-arm64"
      sha256 "0a8625dc63180bae8dc50e39775d30dd8e18dde04732662c25f6c3ea59a3c7e6"
    else
      url "https://static.ampcode.com/cli/0.0.1797552066-gd75723/amp-darwin-x64"
      sha256 "2eac5bfad0092f1aaf1b2c45d3634122caa061d0e279af3c94231c540e217399"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797552066-gd75723/amp-linux-arm64"
      sha256 "5f725fb0489164d5cdf239a4340a641e8383899d9d7d5b828fe41c67e5f45f55"
    else
      url "https://static.ampcode.com/cli/0.0.1797552066-gd75723/amp-linux-x64"
      sha256 "e9444b064e308dd03da54d6384426de398d66875c2913a4df2f73d5eaf1c0bb8"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
