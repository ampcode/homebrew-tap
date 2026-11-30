class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796025637-g19dad7"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796025637-g19dad7/amp-darwin-arm64"
      sha256 "2f7beeeb38a14065e1583266dcb3cf82befddd5dcc7a50673e00f73c6bf8f99c"
    else
      url "https://static.ampcode.com/cli/0.0.1796025637-g19dad7/amp-darwin-x64"
      sha256 "f5f0ca66df475716b2727437400b95269e03c7df9d9fc2196854ea300690fd59"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796025637-g19dad7/amp-linux-arm64"
      sha256 "a96a61759c6bfc7bcd6e9aecf71e309e804783bb6eb0731f68d79be3eeac6f0a"
    else
      url "https://static.ampcode.com/cli/0.0.1796025637-g19dad7/amp-linux-x64"
      sha256 "5c9228bf1df67371117d96cc3c62431fbdc5c23958619922ccbee750dfd78f98"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
