class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796716835-g8f3db1"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796716835-g8f3db1/amp-darwin-arm64"
      sha256 "df40337547472a3f5f514be7c0cfdf728cf4a98d4cf1bff10e51f3da0a13b240"
    else
      url "https://static.ampcode.com/cli/0.0.1796716835-g8f3db1/amp-darwin-x64"
      sha256 "9931b158d1038d4278ffcac9e33f67d75845d4ad6ce9bb2b76cf71d627e4a263"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796716835-g8f3db1/amp-linux-arm64"
      sha256 "0373308236c58225248d0073b09b96b01179e6222a6f6d317c25590ba7d78785"
    else
      url "https://static.ampcode.com/cli/0.0.1796716835-g8f3db1/amp-linux-x64"
      sha256 "2eaffafaadca0dce94a04177828429b1c9d48431aad909e85993a068c096be1b"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
