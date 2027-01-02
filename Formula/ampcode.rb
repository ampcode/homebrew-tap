class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798891237-g792894"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798891237-g792894/amp-darwin-arm64"
      sha256 "d6ed3141594050173db99b2f149885aac5e0a64f577c4acbd0300212db2a63dd"
    else
      url "https://static.ampcode.com/cli/0.0.1798891237-g792894/amp-darwin-x64"
      sha256 "59acee5a0bfdf5725651fce5dfb865c588364256a8b315723ac6e8c123a8f13a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798891237-g792894/amp-linux-arm64"
      sha256 "1fd4bef71868bb17ecb8df75b0c2546252d346a3163e39ccb752f5346a96cdbc"
    else
      url "https://static.ampcode.com/cli/0.0.1798891237-g792894/amp-linux-x64"
      sha256 "f0a5fa4f5b3e05c5d2ccb2a653f7cc96b9409c352cd707e8a469efc271d26181"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
