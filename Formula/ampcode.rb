class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796731248-ga3960d"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796731248-ga3960d/amp-darwin-arm64"
      sha256 "ba168244853ade4731a1a6a56027366eb3b2ce5f0cbce79df5bb82e93117c4a4"
    else
      url "https://static.ampcode.com/cli/0.0.1796731248-ga3960d/amp-darwin-x64"
      sha256 "eee3c453af600649d03cf755677843366ad0265540590d9686751041c31f12bd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796731248-ga3960d/amp-linux-arm64"
      sha256 "6a312acdaec2fc906134e4af7df76a030cd3784eeb98f9a4f780e7812160f7df"
    else
      url "https://static.ampcode.com/cli/0.0.1796731248-ga3960d/amp-linux-x64"
      sha256 "9d6fa65ab975bb1565c889fc3007d5d71ba0b0fb10be2225692c9ae6c7d12afe"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
