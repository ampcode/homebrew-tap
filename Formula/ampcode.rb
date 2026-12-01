class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796097671-gc976f7"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796097671-gc976f7/amp-darwin-arm64"
      sha256 "679d89d1d4c360f674af03c3ac8202ca7f61982ac278f66d1c2de3e8ae3285ad"
    else
      url "https://static.ampcode.com/cli/0.0.1796097671-gc976f7/amp-darwin-x64"
      sha256 "56ac0ea3a8f530658ce3b52fb2e1cde9a72cfe26651829e10421dd7e3f19a22b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796097671-gc976f7/amp-linux-arm64"
      sha256 "ef876927ecd2fc6774581cad7732d0b6987fb9b19232d1caeaff2793ebd3bd9d"
    else
      url "https://static.ampcode.com/cli/0.0.1796097671-gc976f7/amp-linux-x64"
      sha256 "f1e850e137b4283e9241deb8a6de198074bf84724c370568324b1f86dc9404d5"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
