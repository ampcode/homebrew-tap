class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796311791-ge8d0dd"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796311791-ge8d0dd/amp-darwin-arm64"
      sha256 "964dae69e74c86bbd5017ecb143b3ea775f8d1665f5f515e910a437ad081cd97"
    else
      url "https://static.ampcode.com/cli/0.0.1796311791-ge8d0dd/amp-darwin-x64"
      sha256 "c07f57ca9a6f1aa9826fe2ab01873dd034c7bf7d79acddf3cea6edc9b89deda9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796311791-ge8d0dd/amp-linux-arm64"
      sha256 "058591adfec02016a3a5c13e52d3761990705c62c9d0b36efdc22d5615d943c6"
    else
      url "https://static.ampcode.com/cli/0.0.1796311791-ge8d0dd/amp-linux-x64"
      sha256 "8df8a5df9d3f9eb49811c71adee5fb5131c4036eae0774757f04032377e73af0"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
