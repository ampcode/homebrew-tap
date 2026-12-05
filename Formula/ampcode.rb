class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796500835-g20916d"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796500835-g20916d/amp-darwin-arm64"
      sha256 "048360216fc11183ea7dc4ded9e29716fa4bdd5c381da62ed73043568cd7b0d7"
    else
      url "https://static.ampcode.com/cli/0.0.1796500835-g20916d/amp-darwin-x64"
      sha256 "a305a5c075fb5ea90376836f917c1276ef2337c43a70b52763a41a5395a89a84"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796500835-g20916d/amp-linux-arm64"
      sha256 "7ffac81e8f0106829556fe3bc634763dcd6472a916070d7e8640eb89f8deda35"
    else
      url "https://static.ampcode.com/cli/0.0.1796500835-g20916d/amp-linux-x64"
      sha256 "b9e4dcd869701e5427a42c1e04e004e6d7919463c8091f4e460bb487b7012920"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
