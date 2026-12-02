class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796241656-g93026d"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796241656-g93026d/amp-darwin-arm64"
      sha256 "92d573ac9b9445f8ac5dec369deadc3337f766d92ee1cdba8032133b7811d19e"
    else
      url "https://static.ampcode.com/cli/0.0.1796241656-g93026d/amp-darwin-x64"
      sha256 "830d37e54657397b85b45c396d1089609050f7b1abef1f82e31f97489734f506"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796241656-g93026d/amp-linux-arm64"
      sha256 "04beef0013c1ca6bf993373a8928887c647eed71ad843da8865c4abddde7044a"
    else
      url "https://static.ampcode.com/cli/0.0.1796241656-g93026d/amp-linux-x64"
      sha256 "e764e693380251fc845b8105edd37be4b3987500ffec732bad322d0da189355f"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
