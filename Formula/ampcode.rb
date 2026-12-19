class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797667241-g027492"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797667241-g027492/amp-darwin-arm64"
      sha256 "635a99a7f28a3df8a7896ad8b66d09e1d5573e4a11c608262ee7cc378956b17b"
    else
      url "https://static.ampcode.com/cli/0.0.1797667241-g027492/amp-darwin-x64"
      sha256 "486b578504b6834f297491e8bf51eedf2152b7c2764b1c0ecacf182e9af7ede9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797667241-g027492/amp-linux-arm64"
      sha256 "62bec34ba8bd82a7a5dce3f281e05c9c4b46eb8ff6843ff662cb9500b32a855e"
    else
      url "https://static.ampcode.com/cli/0.0.1797667241-g027492/amp-linux-x64"
      sha256 "8c3f23790532228dbcce263a07e0cdff050ce4837873551af125848f02034bd9"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
