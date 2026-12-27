class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798329666-g0c7ead"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798329666-g0c7ead/amp-darwin-arm64"
      sha256 "068bedab697d6603720ea99d1c24fe26f04c5bfd1eb61e3cf8e0fb8630e5957f"
    else
      url "https://static.ampcode.com/cli/0.0.1798329666-g0c7ead/amp-darwin-x64"
      sha256 "fa16acab3b60a2fa04266f1e347c07cd427c82edc4c2d0bfd1e01987ef2de726"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798329666-g0c7ead/amp-linux-arm64"
      sha256 "a25d1443e005c03de33bc28e47c6109ea2285cc08bf6ba40d79b061a3d81e33c"
    else
      url "https://static.ampcode.com/cli/0.0.1798329666-g0c7ead/amp-linux-x64"
      sha256 "aea8d370a8cc21051ea947d2972599a066c2aa71e2f6e79390ad9b0277250261"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
