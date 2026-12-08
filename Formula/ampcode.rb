class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796702438-g53683a"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796702438-g53683a/amp-darwin-arm64"
      sha256 "7c0c2f9c023ea5892205412a96616662246237955a1e26c35ff2cca8d40d6cf3"
    else
      url "https://static.ampcode.com/cli/0.0.1796702438-g53683a/amp-darwin-x64"
      sha256 "eb0c8ecb5e05c9f6952b8ef08695b29e413a6c34a1d29fe2157e39f2114652f6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796702438-g53683a/amp-linux-arm64"
      sha256 "38fef287fade7135e435ec4c4e45201100f0b69e90653839dfac21bdb2b399ae"
    else
      url "https://static.ampcode.com/cli/0.0.1796702438-g53683a/amp-linux-x64"
      sha256 "d9c1a2047b47485648617406e82a6c2a76cdd5496dede4c63ef4c540ed81e20d"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
