class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798761652-g8d5bf2"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798761652-g8d5bf2/amp-darwin-arm64"
      sha256 "3a0716ed4821030424bab5aa596bf6c0c9a9b8d2db6b9d559ad8b7cc50fbd213"
    else
      url "https://static.ampcode.com/cli/0.0.1798761652-g8d5bf2/amp-darwin-x64"
      sha256 "9b3e2952cb3547d1dbd858340133d29c1a808be9f15364a4855a52318ae3c5fd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798761652-g8d5bf2/amp-linux-arm64"
      sha256 "019dbbcd9d2b9fb7590bc322fbabc2f67e93a2f861507b006d99b02fa866323d"
    else
      url "https://static.ampcode.com/cli/0.0.1798761652-g8d5bf2/amp-linux-x64"
      sha256 "b2157c0fb7fa3cff03db2c43d5f93d4eda047a3309a224ab8147e5f7b7d929d7"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
