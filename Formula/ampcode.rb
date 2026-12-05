class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796428855-g8fbc69"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796428855-g8fbc69/amp-darwin-arm64"
      sha256 "9fe8cd76c68b6ccb300f7aa52bdb715271df353f7e767d909a0b24b162bc92e7"
    else
      url "https://static.ampcode.com/cli/0.0.1796428855-g8fbc69/amp-darwin-x64"
      sha256 "7f36163440a490291383839c3ca177b0fda55f9de41eba11ed3ba46a84a53d6b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796428855-g8fbc69/amp-linux-arm64"
      sha256 "ede30cd236b061ea38918fa25d124a09afa61445f050ff380211c527f5811c71"
    else
      url "https://static.ampcode.com/cli/0.0.1796428855-g8fbc69/amp-linux-x64"
      sha256 "ca336b2c4dd20259a1def5da76c4cf2cb66719f766138b381cf05db7cdd18b90"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
