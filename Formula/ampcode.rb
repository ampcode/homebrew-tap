class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796140857-g919975"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796140857-g919975/amp-darwin-arm64"
      sha256 "efaa31f91a666ea329ab75d0891997b2aead0eef91c58187cd0e44206204b63b"
    else
      url "https://static.ampcode.com/cli/0.0.1796140857-g919975/amp-darwin-x64"
      sha256 "75b4a6b8ccb2ef947b88bddbd688e7640c1dec4d73e790499a1ca9203855e231"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796140857-g919975/amp-linux-arm64"
      sha256 "4f6c4b21d8fdea3e79604eb0373fd463c45d2fa3d128186550519b81149ca855"
    else
      url "https://static.ampcode.com/cli/0.0.1796140857-g919975/amp-linux-x64"
      sha256 "824853d935cbd2aedb38e086442bf8d35c542dd213361ff8fcc91109241477b5"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
