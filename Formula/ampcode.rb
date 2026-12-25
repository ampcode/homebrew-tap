class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798214447-ge7dc60"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798214447-ge7dc60/amp-darwin-arm64"
      sha256 "87e08f52de4f91b7f82d3f48133500cd69ca3a056d2bc2df42ea4eabc7d19727"
    else
      url "https://static.ampcode.com/cli/0.0.1798214447-ge7dc60/amp-darwin-x64"
      sha256 "d6a5e0e94f015a1c54b1a46c278945f86fcbc92c9647992e9d339c6032453d6e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798214447-ge7dc60/amp-linux-arm64"
      sha256 "c39ad10905e1b2a76e0518dc13de0c0ce7031ff3620a523d8347f366229b718f"
    else
      url "https://static.ampcode.com/cli/0.0.1798214447-ge7dc60/amp-linux-x64"
      sha256 "c3ebbd56486740706bb7a86c170ee1e3001d8f87b65897039393d6e7b94d4269"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
