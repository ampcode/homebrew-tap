class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797449511-gf4bb46"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797449511-gf4bb46/amp-darwin-arm64"
      sha256 "d4bdcb83350a7e40a86081668a8f2cb6aa523705ea44983a42ea64722a44a8fc"
    else
      url "https://static.ampcode.com/cli/0.0.1797449511-gf4bb46/amp-darwin-x64"
      sha256 "9362718f318432468117811c2377e4b7ce63f06677312c87ac40d82d4f17cdfb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797449511-gf4bb46/amp-linux-arm64"
      sha256 "e75237ea9bc4f478cffc45695545f19c87315c0e2fbe8c0765b457cb6212f62f"
    else
      url "https://static.ampcode.com/cli/0.0.1797449511-gf4bb46/amp-linux-x64"
      sha256 "99a5d4646b65db8f65099e2a51caf44af4120f709b7c3750fef2593a97dddcd6"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
