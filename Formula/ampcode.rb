class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797984065-gc40dae"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797984065-gc40dae/amp-darwin-arm64"
      sha256 "08671bc69535b736070d0882e929f5e1efe776b9a235ac49ef33bfcec351c657"
    else
      url "https://static.ampcode.com/cli/0.0.1797984065-gc40dae/amp-darwin-x64"
      sha256 "246308212a2afbb137997ee267f2959b82200694e3ffe61c2a9131a9200d9bd7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797984065-gc40dae/amp-linux-arm64"
      sha256 "08fee4337db5096f7f00564d1d23b043bb72c813038718e41cc7440b778e10d6"
    else
      url "https://static.ampcode.com/cli/0.0.1797984065-gc40dae/amp-linux-x64"
      sha256 "d4f7f6b14333ce39d79c8a96856c6b838a62b5057f44356377c0584e14db0b02"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
