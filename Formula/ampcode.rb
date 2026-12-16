class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797379264-g36b874"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797379264-g36b874/amp-darwin-arm64"
      sha256 "34b8a3d3fae5ffd77dffe9a580541bba49445c5bb857c5d11ad52dfb893fb05d"
    else
      url "https://static.ampcode.com/cli/0.0.1797379264-g36b874/amp-darwin-x64"
      sha256 "8d08e0b100c2d5e8ec6c057f41473728a411f3eee48c9f3d6147b26bf5bbd667"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797379264-g36b874/amp-linux-arm64"
      sha256 "d85d84ac37cb0d52e861b8252378f82e7c35e514b9b94d2917e9dae23b5819c1"
    else
      url "https://static.ampcode.com/cli/0.0.1797379264-g36b874/amp-linux-x64"
      sha256 "d7354f832cefa390d3c92dbe5d3aee1714213da8b2c69eddc361d18ea21c36a9"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
