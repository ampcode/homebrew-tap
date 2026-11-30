class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796054441-g594c87"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796054441-g594c87/amp-darwin-arm64"
      sha256 "331f9265624caa60c2cd42f0f30fc64337633a29a33ed0a70871c41da6c7f7df"
    else
      url "https://static.ampcode.com/cli/0.0.1796054441-g594c87/amp-darwin-x64"
      sha256 "652075c58b71ae6fb18b3b5d3d412ba04736de2e9079e648ce5ed5e6524f01af"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796054441-g594c87/amp-linux-arm64"
      sha256 "4e74fd66d49b5c68a602001faf3e1761ea482f84a1ab31cbb8cc72ad664d9ef8"
    else
      url "https://static.ampcode.com/cli/0.0.1796054441-g594c87/amp-linux-x64"
      sha256 "ad10fefdbece5ff6dd9125ee0c1c402ff0be495c2fb9211e47e1c0ac1fe431b8"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
