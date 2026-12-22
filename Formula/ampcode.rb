class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797912038-g99059a"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797912038-g99059a/amp-darwin-arm64"
      sha256 "d8acd26b845182b2afb32c8f573febcb8bec996dabc8f7e72e5fec069926d77a"
    else
      url "https://static.ampcode.com/cli/0.0.1797912038-g99059a/amp-darwin-x64"
      sha256 "2bedc9815eba9ca9c9f1b386daf332e578a5ad166e488fccbd6cf089d774877f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797912038-g99059a/amp-linux-arm64"
      sha256 "53049c5d46e32c9febb7bae5757bdf3c2a09b848b009176d3d5fcdbe96861cd1"
    else
      url "https://static.ampcode.com/cli/0.0.1797912038-g99059a/amp-linux-x64"
      sha256 "d304c084283ee4987577686aadf5f553ed241d4e8c080cb23ce416bf572ac0aa"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
