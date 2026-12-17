class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797494452-g419e3d"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797494452-g419e3d/amp-darwin-arm64"
      sha256 "0477f3724500ce1d909e653ff14a4d4344d865337ab48624572172f7b2ff0c07"
    else
      url "https://static.ampcode.com/cli/0.0.1797494452-g419e3d/amp-darwin-x64"
      sha256 "981097bd7addf922b6ea4089cae78c6170d0a012f751c2fcf77f06cf336dbdf6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797494452-g419e3d/amp-linux-arm64"
      sha256 "cf6f60cbcdd0faa08a7b12c4c4bc7d281dde3b73d63dd6a74b5cbfb858fabf42"
    else
      url "https://static.ampcode.com/cli/0.0.1797494452-g419e3d/amp-linux-x64"
      sha256 "ee6663c0e4a97e1295115702c69ce4bcac4aea8ddb0d5b2e7145e3638785d58e"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
