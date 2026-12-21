class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797811246-g791c9a"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797811246-g791c9a/amp-darwin-arm64"
      sha256 "1ac2b56847d83b0b32bf338c74a6a67b55ff1e9abbfb5f37dfb6f5c6354dcf80"
    else
      url "https://static.ampcode.com/cli/0.0.1797811246-g791c9a/amp-darwin-x64"
      sha256 "80714b545b9df20445ad6777bbd91f647d19d76264ace354e7aef54abcb5205a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797811246-g791c9a/amp-linux-arm64"
      sha256 "f48b0ba241c76b2982f64f04cb89c255830380045cff8a907c8211e1989ed283"
    else
      url "https://static.ampcode.com/cli/0.0.1797811246-g791c9a/amp-linux-x64"
      sha256 "4012a6458000136d711f30229d9f3cd2de6d66643a969a91623b0a5f832f3ed3"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
