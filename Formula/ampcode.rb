class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796068833-g61a0bf"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796068833-g61a0bf/amp-darwin-arm64"
      sha256 "a4f9f3f51ca29190dc947d8c6e6017c79c1842773a1c7694a9952a7b434934fb"
    else
      url "https://static.ampcode.com/cli/0.0.1796068833-g61a0bf/amp-darwin-x64"
      sha256 "569832eaed993005f855f564ad46a2d1789956c0612cd617d4eb9cad5be58eb6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796068833-g61a0bf/amp-linux-arm64"
      sha256 "37e4a6b6025a47a711b2ce946c6b09ade67fc6f4fa2e5326ce22a3baca51dbbb"
    else
      url "https://static.ampcode.com/cli/0.0.1796068833-g61a0bf/amp-linux-x64"
      sha256 "ab733c37bbbb378a58bd2e48355a0c21469b87d8977ef6a7db90921d6e554ddd"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
