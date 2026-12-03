class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796299257-g01ce3c"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796299257-g01ce3c/amp-darwin-arm64"
      sha256 "14757bf8295714ef02e7e2594d4c4d7278a475a6546a38003ce585344e629600"
    else
      url "https://static.ampcode.com/cli/0.0.1796299257-g01ce3c/amp-darwin-x64"
      sha256 "61a097fd1c54c20c4035801003f02ef5e53ba5eda2b902da83ec870aaeda067b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796299257-g01ce3c/amp-linux-arm64"
      sha256 "392a57db61eeed3f51abd8be267f9599d23e4bf3d1a1706e1b126c482f8dd731"
    else
      url "https://static.ampcode.com/cli/0.0.1796299257-g01ce3c/amp-linux-x64"
      sha256 "ac25b05921819956e5c286e27fbc639b5222f2eb105c26253410646b048c7fea"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
