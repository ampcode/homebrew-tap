class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798459239-g35b8ba"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798459239-g35b8ba/amp-darwin-arm64"
      sha256 "248ed2586b0af06fd53954ce6acd131c30a30976920d6a4c19c6216a529ac803"
    else
      url "https://static.ampcode.com/cli/0.0.1798459239-g35b8ba/amp-darwin-x64"
      sha256 "2b7be9106fc1588e2a43bbf888411eee926c0e98fb5ff50174e6be481ffe5a41"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798459239-g35b8ba/amp-linux-arm64"
      sha256 "81e032e466ff9e969e8bd84ce98f0f62da987d840b6128e790ed5fbff65e48e1"
    else
      url "https://static.ampcode.com/cli/0.0.1798459239-g35b8ba/amp-linux-x64"
      sha256 "296498b8d6eb63ef1df5125036bebd94b7834ce34c71d32a0e009b6b38ab6e87"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
