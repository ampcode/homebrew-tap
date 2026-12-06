class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796529644-g648c0c"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796529644-g648c0c/amp-darwin-arm64"
      sha256 "3c69e23978e755bd2136775a0aa5b10121a2ec2697ded87ad4069236f5d1923c"
    else
      url "https://static.ampcode.com/cli/0.0.1796529644-g648c0c/amp-darwin-x64"
      sha256 "5903b187ee49cc05515987b138ff14b70d86520b14db55cf30d009742dc2b44b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796529644-g648c0c/amp-linux-arm64"
      sha256 "038d9a64e85ecb3eb2ae5cf1527a62078c9feb6206137e5be67f7e8981be82f2"
    else
      url "https://static.ampcode.com/cli/0.0.1796529644-g648c0c/amp-linux-x64"
      sha256 "f65ef2bfe86e6551492aed761744046a48ef091f897e58182673959f5d147326"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
