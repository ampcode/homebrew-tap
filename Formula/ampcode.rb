class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797955246-g1cf822"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797955246-g1cf822/amp-darwin-arm64"
      sha256 "07b5cd75a09c7729287a80fff664a330de48bfb960e84ff5414618a54623b888"
    else
      url "https://static.ampcode.com/cli/0.0.1797955246-g1cf822/amp-darwin-x64"
      sha256 "32dfadc7a3cffe71a0f527dd4cf96ae1ab19d4a835a61a8990793d45767a19d7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797955246-g1cf822/amp-linux-arm64"
      sha256 "f22f8194d80be7ffe512a1568f3327812afb7413720d171093f33da3b7f7448d"
    else
      url "https://static.ampcode.com/cli/0.0.1797955246-g1cf822/amp-linux-x64"
      sha256 "9129030533dac3ef13c6743a117c4df30a214306f970e5c73d04ddf35495a661"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
