class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796169676-g806283"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796169676-g806283/amp-darwin-arm64"
      sha256 "d942650d7a6b0935409113669400ff3bde7802bbd8f58eb24a50e0c187d87050"
    else
      url "https://static.ampcode.com/cli/0.0.1796169676-g806283/amp-darwin-x64"
      sha256 "04f7e9e81649cc7081e4a362506fcdbf6fe074a52e833d933ef44b8f41142573"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796169676-g806283/amp-linux-arm64"
      sha256 "2a22a0c3065ea299cadb24b0da7f96b88192c469391f30ba5e636b6a3820efb0"
    else
      url "https://static.ampcode.com/cli/0.0.1796169676-g806283/amp-linux-x64"
      sha256 "be367293b9e5c4c35fd94847f41ae53a53e086564f61ee4bc894566ede5561a3"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
