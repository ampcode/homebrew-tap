class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796227245-g2b8106"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796227245-g2b8106/amp-darwin-arm64"
      sha256 "af8aebb7126851765428ca25ec15e05fba9c042e7b07d1b6b8cb394b8c0afcf5"
    else
      url "https://static.ampcode.com/cli/0.0.1796227245-g2b8106/amp-darwin-x64"
      sha256 "539c59f351eac75797ec757eae607df1e15374fa2919f3355224803a30124719"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796227245-g2b8106/amp-linux-arm64"
      sha256 "0cd57621a5c09e7ee956597deb88e311adb7263475af550d90767c702536b0a1"
    else
      url "https://static.ampcode.com/cli/0.0.1796227245-g2b8106/amp-linux-x64"
      sha256 "dcfc315fe4bd5a97d0bb48a3da2964834f01cc40af2e586a69e20121539118d9"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
