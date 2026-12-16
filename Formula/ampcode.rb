class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797422445-g4c8a6f"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797422445-g4c8a6f/amp-darwin-arm64"
      sha256 "30653f73452cba897c43e4366eed43167f283863c4049b1f78165baf78d0bb6f"
    else
      url "https://static.ampcode.com/cli/0.0.1797422445-g4c8a6f/amp-darwin-x64"
      sha256 "6d0ffe67c0fa69b085a2f0c0dfd7090010d8afc533afe8db2b79a06ad7a74112"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797422445-g4c8a6f/amp-linux-arm64"
      sha256 "95011ca4139470629a060e94d0f01420e3182de1163bdd4a428d11ff270d45fc"
    else
      url "https://static.ampcode.com/cli/0.0.1797422445-g4c8a6f/amp-linux-x64"
      sha256 "bc6d6bd913417d3258b8966806fa2ed57ec27a1ebb482a1d1484fae654b3581e"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
