class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797249645-g0a715d"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797249645-g0a715d/amp-darwin-arm64"
      sha256 "331546896a3f30ef00c75ffe8a3747322fbb74cab287a2d0de176fd51f7d387d"
    else
      url "https://static.ampcode.com/cli/0.0.1797249645-g0a715d/amp-darwin-x64"
      sha256 "71719ea22a367821d64d353b30f4664e999922cc6f0e8618e2ddd6da2073c64d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797249645-g0a715d/amp-linux-arm64"
      sha256 "a0c3f74ef361da7a3413bf5e3dcd58077eaefe42157c2dd4e03283880a872644"
    else
      url "https://static.ampcode.com/cli/0.0.1797249645-g0a715d/amp-linux-x64"
      sha256 "a845360757e78c600c677325b4c97ba86e989fd99436ad2e72cf3d6619ea99cf"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
