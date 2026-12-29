class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798502459-gb9954b"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798502459-gb9954b/amp-darwin-arm64"
      sha256 "b6fee51c5c6e993ec2d01e72653e64a5a2e3c72f84d5a3020141017f1401102b"
    else
      url "https://static.ampcode.com/cli/0.0.1798502459-gb9954b/amp-darwin-x64"
      sha256 "3279095cd10ed9df353aba6f61c5418d4910bb0de09521dde14e5870bad7803f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798502459-gb9954b/amp-linux-arm64"
      sha256 "2da7bc241f893a8d2a3669101c6c33d70bcb45c36e601bf3dfe4b185e56385cb"
    else
      url "https://static.ampcode.com/cli/0.0.1798502459-gb9954b/amp-linux-x64"
      sha256 "80b92a7ce440d3cb46f3afdf414fa4185c0b9e8da63add0d14cd61a45f5b10a7"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
