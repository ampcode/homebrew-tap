class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797163260-g3cc5a8"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797163260-g3cc5a8/amp-darwin-arm64"
      sha256 "f8d070c454baf174b17486bfef2fb5b44009bc11ad9e8550715522b08c80ef16"
    else
      url "https://static.ampcode.com/cli/0.0.1797163260-g3cc5a8/amp-darwin-x64"
      sha256 "8448a88b9282ad55a51f05fd7e3e41cc6785348a6e8ee1707f21e21eeea7fe3e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797163260-g3cc5a8/amp-linux-arm64"
      sha256 "97ce019742cb167f997a1e5d9d64f6462359b5d146b9f4992fcda6c390ffc46c"
    else
      url "https://static.ampcode.com/cli/0.0.1797163260-g3cc5a8/amp-linux-x64"
      sha256 "11b32a304aeaceb9363a0ab36bbca51e34908d58cb32822ece7e781449e35f34"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
