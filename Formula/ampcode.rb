class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797105643-g70ef0f"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797105643-g70ef0f/amp-darwin-arm64"
      sha256 "5f053f4116e322fb15ab9d38ee60b859e22e69b9b8d97910f8995471ffac2ad8"
    else
      url "https://static.ampcode.com/cli/0.0.1797105643-g70ef0f/amp-darwin-x64"
      sha256 "97b2279d19479cba30c5a02731fd163603687713a9d838df8656a6d6fd123ddf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797105643-g70ef0f/amp-linux-arm64"
      sha256 "35b0928b2a875fdf81f4204f5a97d959029b2897db72069f09fff3b796d184bc"
    else
      url "https://static.ampcode.com/cli/0.0.1797105643-g70ef0f/amp-linux-x64"
      sha256 "3f9a1207e9a26b8dd8918e58123a098c886e25a84facc0db37f8a3f7f3a6c5c0"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
