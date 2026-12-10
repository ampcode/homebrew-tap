class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796860865-g867bc3"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796860865-g867bc3/amp-darwin-arm64"
      sha256 "dc4646168ed762b6b50e75761f0d6add5d5c22ca497aead92eea4a7e45e2c525"
    else
      url "https://static.ampcode.com/cli/0.0.1796860865-g867bc3/amp-darwin-x64"
      sha256 "4d296cf4d90238de4643a2324a049ae91a4d21c1ce68785c3726d14587cc72b6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796860865-g867bc3/amp-linux-arm64"
      sha256 "fbe6697099c1c0ea30b0cf37e0edbdc8cf358dc617e73413dfdcb10fe3805da1"
    else
      url "https://static.ampcode.com/cli/0.0.1796860865-g867bc3/amp-linux-x64"
      sha256 "0427876d9158d1fdfd7c115588a590bc01cc4d8c04bbde734cccee58606af6ae"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
