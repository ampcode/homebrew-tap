class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798553379-ga9954a"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798553379-ga9954a/amp-darwin-arm64"
      sha256 "10a3d75bb9bc65c5117a3b44d623c8c43f84b4d3765d26fc2e4d7abd899a754a"
    else
      url "https://static.ampcode.com/cli/0.0.1798553379-ga9954a/amp-darwin-x64"
      sha256 "997d0c81e9a2946e8eb50b75512146bbda2fa3db8dc6e9e1431328799cc2ad76"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798553379-ga9954a/amp-linux-arm64"
      sha256 "7e0eff993e30653a0fff114c89b6455884a6ca2e6d5c0da43262e8f309f6401e"
    else
      url "https://static.ampcode.com/cli/0.0.1798553379-ga9954a/amp-linux-x64"
      sha256 "fc2f055d3e549f4cc3a16e29f854a8552209e7f49aaf9cb8bed8b3a4cd7e4343"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
