class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798401640-gc77e98"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798401640-gc77e98/amp-darwin-arm64"
      sha256 "0a006bb199cd48d0478a20bab1998c200041992b04accb7c528283471b7bcd86"
    else
      url "https://static.ampcode.com/cli/0.0.1798401640-gc77e98/amp-darwin-x64"
      sha256 "fe35c9bf97b21fe06cc0c669ecc721bac4b0e26283a14cf3d4ecfab8b85fe8c4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798401640-gc77e98/amp-linux-arm64"
      sha256 "649d23b7f6ca3082066d0fe26aa714275f9aa0ef33c039849986970b2d90be05"
    else
      url "https://static.ampcode.com/cli/0.0.1798401640-gc77e98/amp-linux-x64"
      sha256 "ea45d52f71fb5ab0c845511c9b1b74a607035cfc9afe76a21c0bd8f20cb1ddf1"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
