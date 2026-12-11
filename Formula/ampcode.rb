class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796961643-g2f103c"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796961643-g2f103c/amp-darwin-arm64"
      sha256 "40d599e24fb2c42e94c59f6d284ca16c9c30defd60ec442a14b44d1e253b838e"
    else
      url "https://static.ampcode.com/cli/0.0.1796961643-g2f103c/amp-darwin-x64"
      sha256 "901dede3460337dde361962241239b61f42dc6b89ea4596e983783c810f8a9af"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796961643-g2f103c/amp-linux-arm64"
      sha256 "2ecf736eac90bf0e1c837347a037546df2d76d1e0d11e85ee1b78ea2180f5c8b"
    else
      url "https://static.ampcode.com/cli/0.0.1796961643-g2f103c/amp-linux-x64"
      sha256 "f247db77049d462601a6d4e6d139750adc277b6c1c6ca39f4d669b9f34c2beee"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
