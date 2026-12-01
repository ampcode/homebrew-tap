class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796155247-ga8c9dc"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796155247-ga8c9dc/amp-darwin-arm64"
      sha256 "3cf7976755711b1d0d25e40731a381ad75ce7158ae4e7321d82fa74c52cd347b"
    else
      url "https://static.ampcode.com/cli/0.0.1796155247-ga8c9dc/amp-darwin-x64"
      sha256 "c5a94e3ba66342685c838f33cb628cc66f976129a568bf9a7a97d21d22139b59"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796155247-ga8c9dc/amp-linux-arm64"
      sha256 "71d97a68f6492a2d318d7c21e21759c480053a69954f135846ea6db4ce94dbba"
    else
      url "https://static.ampcode.com/cli/0.0.1796155247-ga8c9dc/amp-linux-x64"
      sha256 "68953a53b29380261151d65b63ed2d9037995253694a292ce5feace5d226bea8"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
