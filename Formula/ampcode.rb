class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796865003-gf88f8f"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796865003-gf88f8f/amp-darwin-arm64"
      sha256 "9dbbfa1db709a9746c35c905212dbb1d868eff584cb3cbf964afec7fb61584dc"
    else
      url "https://static.ampcode.com/cli/0.0.1796865003-gf88f8f/amp-darwin-x64"
      sha256 "59cc3c843c76ac174eb90734d3d88f1933dbcd052c130428a19e431aabf85c2b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796865003-gf88f8f/amp-linux-arm64"
      sha256 "76dd690877061d85ca857ccd24d5b31bdd271cbf3de4acab42a37c9b2cfa0536"
    else
      url "https://static.ampcode.com/cli/0.0.1796865003-gf88f8f/amp-linux-x64"
      sha256 "3dae192410a955e189cb4853baa3663dc503ae684f3d41b1aa67833dff4637fb"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
