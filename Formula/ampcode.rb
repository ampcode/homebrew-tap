class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797782441-g7caf91"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797782441-g7caf91/amp-darwin-arm64"
      sha256 "e78454f488fdf5f1c6056b83b17eed501675661785cbc32f23e7da6b0620b846"
    else
      url "https://static.ampcode.com/cli/0.0.1797782441-g7caf91/amp-darwin-x64"
      sha256 "31e9c3a42ef86ae0c349ebe5c6b6ac4f51f498c0e0be3c636060855297a4bda7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797782441-g7caf91/amp-linux-arm64"
      sha256 "9f87c25d526498ddc31cb1d3848966abc149f4f6d2aceb930d345f71602f0adf"
    else
      url "https://static.ampcode.com/cli/0.0.1797782441-g7caf91/amp-linux-x64"
      sha256 "853b61558005a259d654008859982e60f6946457b0254d2f1dd2c5312ec710e3"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
