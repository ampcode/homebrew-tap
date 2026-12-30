class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798660842-g3425b5"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798660842-g3425b5/amp-darwin-arm64"
      sha256 "c0fb28a6eb2fad45d9192c7d9e89f81b98340c0844b488ec0a6545377cd32af3"
    else
      url "https://static.ampcode.com/cli/0.0.1798660842-g3425b5/amp-darwin-x64"
      sha256 "55ba82c3cef1e7333b119581661dedb052c139ec71892023dd85c3d01d8cb9c4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798660842-g3425b5/amp-linux-arm64"
      sha256 "108d9df4b394562415043b64d70cefdaea460df0969733c504405cbd087a2f01"
    else
      url "https://static.ampcode.com/cli/0.0.1798660842-g3425b5/amp-linux-x64"
      sha256 "5faec23166d17a83e83358b58c47662ac876970b6be4c9e46a4723a8e5c1aa25"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
