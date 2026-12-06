class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796587248-g270894"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796587248-g270894/amp-darwin-arm64"
      sha256 "985369249ed1be62a683ccd7859a7a1b8468b9f66814e3970e786227e450fc91"
    else
      url "https://static.ampcode.com/cli/0.0.1796587248-g270894/amp-darwin-x64"
      sha256 "562d43b9032d4b3d63641a1dd5ea6aabd393d88e4f7065d84cf3ce92df2519ba"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796587248-g270894/amp-linux-arm64"
      sha256 "6e38d4626ea1db275f78f0552fdb9917211faf0529a35d1e6090f5ea29601b58"
    else
      url "https://static.ampcode.com/cli/0.0.1796587248-g270894/amp-linux-x64"
      sha256 "31c1c501a42e0953e2bdce2cca74654eede8f2430af57757f186b5a7815581a7"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
