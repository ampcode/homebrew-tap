class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797796839-g37a007"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797796839-g37a007/amp-darwin-arm64"
      sha256 "ef28c213514ff9de864101d86d85604485740e11b8579c50b05130deaa3ba1d5"
    else
      url "https://static.ampcode.com/cli/0.0.1797796839-g37a007/amp-darwin-x64"
      sha256 "ee8b07bc82434a3f30ba00c72f7641dd7a238c9ec518dacc6e91a5b19457ffe7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797796839-g37a007/amp-linux-arm64"
      sha256 "696f1e309f8aa4887983013ca59a201128bbd18e87d428e582b736c190493c45"
    else
      url "https://static.ampcode.com/cli/0.0.1797796839-g37a007/amp-linux-x64"
      sha256 "fddd949f0f10f888d29074b617117d722a47a7a1ea7745591c4802aed2656e78"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
