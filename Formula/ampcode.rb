class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797854438-gacdabd"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797854438-gacdabd/amp-darwin-arm64"
      sha256 "ed05f4286470c1786fbc78e1566ba3d5e4d96b2074be26c92f2120306d76a651"
    else
      url "https://static.ampcode.com/cli/0.0.1797854438-gacdabd/amp-darwin-x64"
      sha256 "b8f90f5abf4e193251e407ef400c78e11a897ee924ceff15c690fab878dca932"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797854438-gacdabd/amp-linux-arm64"
      sha256 "4f1da64ddd3f51270d595e18b2563716ac29eec25cccbe6d66a4f02884fd3942"
    else
      url "https://static.ampcode.com/cli/0.0.1797854438-gacdabd/amp-linux-x64"
      sha256 "6ccdebcaf0565ec9366fabd1631f17e08a5fe923b92f3dc4033a654dfc5ceca1"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
