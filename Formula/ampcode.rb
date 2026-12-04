class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796409813-g979fcb"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796409813-g979fcb/amp-darwin-arm64"
      sha256 "121b52fb7f4666ab8a34085e622bee2e86e96ec5edadda62ea1d1b5b505c799f"
    else
      url "https://static.ampcode.com/cli/0.0.1796409813-g979fcb/amp-darwin-x64"
      sha256 "a24d4706939e5913e725cabdd38fa29f7965443527c792a39832e4bedeb9eb47"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796409813-g979fcb/amp-linux-arm64"
      sha256 "9058872ac1a5b295600bbbf41d4933431a34ad347f8608e1d65b91beaf4199a5"
    else
      url "https://static.ampcode.com/cli/0.0.1796409813-g979fcb/amp-linux-x64"
      sha256 "6edd8892f65d90bea5ea0c55c3ae8c96e76c6c6aa7f8f1d8d954881135a3e50b"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
