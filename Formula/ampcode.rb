class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1795982435-ga4acde"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1795982435-ga4acde/amp-darwin-arm64"
      sha256 "c2136903f051ad4bc5ba6a13a8586a173f6f5f34697ef65139bb323420476430"
    else
      url "https://static.ampcode.com/cli/0.0.1795982435-ga4acde/amp-darwin-x64"
      sha256 "32ac6315d5b7a221c42491e8a36c95fc7affb7f266ac71d2dd45ab8efe61db01"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1795982435-ga4acde/amp-linux-arm64"
      sha256 "61f37e5b0ada16df61319878cb48d09e41934439082b9155e0271467d673313a"
    else
      url "https://static.ampcode.com/cli/0.0.1795982435-ga4acde/amp-linux-x64"
      sha256 "de3ced162b36f92ddd61867acc10da35db674ae54e3b1f2ed0bc03d74f0189e4"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
