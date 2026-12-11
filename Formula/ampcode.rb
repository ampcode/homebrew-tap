class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796990453-gb372fb"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796990453-gb372fb/amp-darwin-arm64"
      sha256 "1c167537de66ed004b3722b5adb2670a26d203094c7ffb85d33919ae4d0fcbeb"
    else
      url "https://static.ampcode.com/cli/0.0.1796990453-gb372fb/amp-darwin-x64"
      sha256 "2303646b7ecdb14392d4539bfffa5ab88dcd012ace5860411b00d16bc4ac6a59"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796990453-gb372fb/amp-linux-arm64"
      sha256 "fff7181146dd3d34414e336c1ab7f7314afe1e318ecc71641b2e7c0434975adc"
    else
      url "https://static.ampcode.com/cli/0.0.1796990453-gb372fb/amp-linux-x64"
      sha256 "7b7c98b08f6384dcbfa723b43cc3b997119c000b7ac1da0af7888a7cea396dfb"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
