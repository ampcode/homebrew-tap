class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798819236-ga1af33"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798819236-ga1af33/amp-darwin-arm64"
      sha256 "35005eb69d12ccb75cc78f86a7c66ab4e65c3d317a6421d9a1fdbbc57e33d833"
    else
      url "https://static.ampcode.com/cli/0.0.1798819236-ga1af33/amp-darwin-x64"
      sha256 "f7c861676296492876483fef7bd3743982c5ea1f3333cbe0ebedccaeab5e3c00"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798819236-ga1af33/amp-linux-arm64"
      sha256 "eb5b14f1bf81495ad1a6c4f09d5d165d3983b598fe20dee0498c47d055d64663"
    else
      url "https://static.ampcode.com/cli/0.0.1798819236-ga1af33/amp-linux-x64"
      sha256 "d5ad27798c6ff5924244433aa63c1ce86768c1f697a7a369aef47602b7b79788"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
