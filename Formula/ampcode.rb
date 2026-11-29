class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1795939239-g2d9651"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1795939239-g2d9651/amp-darwin-arm64"
      sha256 "9edde42f09025f386953375436a9c428c341af032338fa1f6b86351aa45541f0"
    else
      url "https://static.ampcode.com/cli/0.0.1795939239-g2d9651/amp-darwin-x64"
      sha256 "63bddbcd1ed4fd40b7ad2d1f102c50a17079a65ae6a975aea580549ef2c52693"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1795939239-g2d9651/amp-linux-arm64"
      sha256 "de00f48335dc0b2215d5a86d9d424684b7e8c61a646668994721c17bc491da82"
    else
      url "https://static.ampcode.com/cli/0.0.1795939239-g2d9651/amp-linux-x64"
      sha256 "f86a78c569fc38a5a05d760a892b36818877d5972330d3aea477e03eb887511d"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
