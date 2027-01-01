class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798833632-g0d2a81"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798833632-g0d2a81/amp-darwin-arm64"
      sha256 "7c0d9624b1e5bacec29797b0f55346fafdef8da8f8d07b899825dac438710de7"
    else
      url "https://static.ampcode.com/cli/0.0.1798833632-g0d2a81/amp-darwin-x64"
      sha256 "6727b441ed998448b55d581e87ba1bc8830cd659dae6bd29619a94661f441d8e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798833632-g0d2a81/amp-linux-arm64"
      sha256 "93a22e3018502c92b7e3a92e4ca8c0edf239ff3fe851155151812823c7730045"
    else
      url "https://static.ampcode.com/cli/0.0.1798833632-g0d2a81/amp-linux-x64"
      sha256 "9bfb401536356cae73068f098fb5f45c22a7f7bf03c50549d57b982010cf17e8"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
