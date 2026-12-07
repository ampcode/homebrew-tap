class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796630438-g6600a0"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796630438-g6600a0/amp-darwin-arm64"
      sha256 "6158012b49f3a28611eb6884636a4355622d5f5fcf9ca443ed99a6709c714be4"
    else
      url "https://static.ampcode.com/cli/0.0.1796630438-g6600a0/amp-darwin-x64"
      sha256 "01eee70cb780f2786bf2524e33877f1c6ff80ee63b0ea2bf05c56324192d7fdd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796630438-g6600a0/amp-linux-arm64"
      sha256 "8cb46c92b57b8205e103d630f6908b317aecdea913935de22eb98cabfa7cfdd1"
    else
      url "https://static.ampcode.com/cli/0.0.1796630438-g6600a0/amp-linux-x64"
      sha256 "f964904500d9b63135e7535073faa91d6c8d310cdb8f433e04e9358facc73b79"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
