class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797976953-g648526"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797976953-g648526/amp-darwin-arm64"
      sha256 "25c4deed5823ab1b2b0aff087887759fc0f7f35399cdd970617d4535be9971d5"
    else
      url "https://static.ampcode.com/cli/0.0.1797976953-g648526/amp-darwin-x64"
      sha256 "c7e39def6ea3ed26476863657b6891597650452e93d67647aa209f36854a7ffc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797976953-g648526/amp-linux-arm64"
      sha256 "7eae769a11da62294abe9647fc9056104d6754abcb7d14480b46f75daa681d4d"
    else
      url "https://static.ampcode.com/cli/0.0.1797976953-g648526/amp-linux-x64"
      sha256 "72b651e0022dae1c3e6cdafa7a00b23b90a1ed8302bd035711ec17e8cb4ae3c2"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
