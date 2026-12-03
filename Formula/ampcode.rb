class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796270436-ge5665e"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796270436-ge5665e/amp-darwin-arm64"
      sha256 "e96bf855739c09c6b8f44797e87a24532f175bad6dba78c8f743caee04acab46"
    else
      url "https://static.ampcode.com/cli/0.0.1796270436-ge5665e/amp-darwin-x64"
      sha256 "118fbb0c3de283aa18f581482cc76b70b773da397bcca18a9adca83e14d45c86"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796270436-ge5665e/amp-linux-arm64"
      sha256 "4f2223a000cbc2c03dc74cef9a2a235a4dac5deefe0c73c7234f66aeaa2761d0"
    else
      url "https://static.ampcode.com/cli/0.0.1796270436-ge5665e/amp-linux-x64"
      sha256 "6041e37d773eec281f455c1614e0a1b5a40bb338947fc38b8faca0caa64cbc40"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
