class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798848059-g649233"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798848059-g649233/amp-darwin-arm64"
      sha256 "374d1171475509176f80d4159e8d4240ea022986a62fe31afa59bc0b480613ee"
    else
      url "https://static.ampcode.com/cli/0.0.1798848059-g649233/amp-darwin-x64"
      sha256 "364b6bca912f6e26986f614071ac8128e599853095ca7c964c5b3a31d2dae933"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798848059-g649233/amp-linux-arm64"
      sha256 "34e0915bf2fbd135b4db3fc48d876ce5ad79771fb05b631f633628f83a913e82"
    else
      url "https://static.ampcode.com/cli/0.0.1798848059-g649233/amp-linux-x64"
      sha256 "60d63b7bd416b077abb3843afe3800f4b59bb050279c22246970a5631f77523f"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
