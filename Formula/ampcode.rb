class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798272050-g49ee87"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798272050-g49ee87/amp-darwin-arm64"
      sha256 "57275c8a85a5818cd6730098903591afc1fe35529f1eb8e744d6da33c34d7912"
    else
      url "https://static.ampcode.com/cli/0.0.1798272050-g49ee87/amp-darwin-x64"
      sha256 "92badd205b3fb61a7f8e30639a88f0030ddb4e182c733244763d6e05001110e3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798272050-g49ee87/amp-linux-arm64"
      sha256 "613f7c10682bfe91aa68420d54fbddf04aec51c9e95e8a63574646bf33368416"
    else
      url "https://static.ampcode.com/cli/0.0.1798272050-g49ee87/amp-linux-x64"
      sha256 "7c419990a0332e7c2c1db3ed98b5b4e67a09da7a1921130225187c4c924b0063"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
