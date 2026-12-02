class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796198443-gbbc998"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796198443-gbbc998/amp-darwin-arm64"
      sha256 "41d693ebe6b8247f4036df3e8367ae0c7faf79a905be667f80956e7d1f5d4a94"
    else
      url "https://static.ampcode.com/cli/0.0.1796198443-gbbc998/amp-darwin-x64"
      sha256 "0555b9a395519f8acc1c7c6e5140689a824ca817800aa34498c66764596d4b7a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796198443-gbbc998/amp-linux-arm64"
      sha256 "cd9c631f7aa06c9a804da7f4a2cc3afb746a34f4692a66f501841d4a7d4f58f5"
    else
      url "https://static.ampcode.com/cli/0.0.1796198443-gbbc998/amp-linux-x64"
      sha256 "0016ea30c61ee0e5615c8da463c95a297d762a05a789d8c29ecc4890f74df5d2"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
