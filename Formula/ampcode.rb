class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798099239-g83542b"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798099239-g83542b/amp-darwin-arm64"
      sha256 "0d43ee9e72a7b229bee6d8584c8ade58525cdf95d58ca5b8caa9da5a02d9dc20"
    else
      url "https://static.ampcode.com/cli/0.0.1798099239-g83542b/amp-darwin-x64"
      sha256 "720e1ca339ce0902c981b632795bf859f22d9742d45417b4f19a31109db5af1d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798099239-g83542b/amp-linux-arm64"
      sha256 "8a118a634abdd907261fcf4d34007537c702a04093473161a4c601013d2da715"
    else
      url "https://static.ampcode.com/cli/0.0.1798099239-g83542b/amp-linux-x64"
      sha256 "e160ea5bf02a4bd743c5081743223f575d95fa48995611f3fc2d4c54d2854c30"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
