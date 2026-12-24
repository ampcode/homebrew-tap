class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798113653-g2071c5"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798113653-g2071c5/amp-darwin-arm64"
      sha256 "53358781404504fa5ffd6443caccd495881aa34bd0f02586d427cba4a3215bc2"
    else
      url "https://static.ampcode.com/cli/0.0.1798113653-g2071c5/amp-darwin-x64"
      sha256 "5995f6e33cb5bfc75a3114537719dcf5b50e350ad6c5c79cdf80954d946c6c01"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798113653-g2071c5/amp-linux-arm64"
      sha256 "9447c897c85a440690bcc537c6f29010ca63ad4529b9ada232b23bd78e29f860"
    else
      url "https://static.ampcode.com/cli/0.0.1798113653-g2071c5/amp-linux-x64"
      sha256 "88a4d6e16fe1c02cf18dcda3c811cbb9b72276adbd14463195c5d9ebd5706cb7"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
