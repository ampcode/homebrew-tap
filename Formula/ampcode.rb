class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796048490-gc2c91b"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796048490-gc2c91b/amp-darwin-arm64"
      sha256 "009244b285dffa1ea29f9914baae92f10f0ab8aa24af4f86be385637dc54bf4a"
    else
      url "https://static.ampcode.com/cli/0.0.1796048490-gc2c91b/amp-darwin-x64"
      sha256 "7c735964a57172f4f9251d5de608316ef6decf9f955641bb9e0390da41624d4e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796048490-gc2c91b/amp-linux-arm64"
      sha256 "cbd6c9c727c4b08fb2833c0cd2cc3b31852e60c06c40119760b13212b3f2ccd0"
    else
      url "https://static.ampcode.com/cli/0.0.1796048490-gc2c91b/amp-linux-x64"
      sha256 "86c077ef09c47f62e42d79636183b18565409b817a38bfa2b380983e66e339d4"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
