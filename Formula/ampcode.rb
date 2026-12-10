class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796889643-g032e2f"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796889643-g032e2f/amp-darwin-arm64"
      sha256 "4cdf03458fe37157e2a382f9a953128d0e483c91d25639d785cfa400ba8e7e19"
    else
      url "https://static.ampcode.com/cli/0.0.1796889643-g032e2f/amp-darwin-x64"
      sha256 "055447a1be98168277488d456f5bfb8894a0d1dbdd43c9f7fbb056f1a573f4f6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796889643-g032e2f/amp-linux-arm64"
      sha256 "fb48c912ebe30bc881b30078adbdff131bda9e8294fa4e4be4a4c6d527ea786c"
    else
      url "https://static.ampcode.com/cli/0.0.1796889643-g032e2f/amp-linux-x64"
      sha256 "f525468646b62ef397505090f0a86f5d19359165499f27eb8ecc28a6d2dc8289"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
