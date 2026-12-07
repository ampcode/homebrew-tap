class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796616041-g6c715d"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796616041-g6c715d/amp-darwin-arm64"
      sha256 "15a4ecab4ccbf693aa3cac115c08091a3439ae457a71467abff2c4b0f0a39d07"
    else
      url "https://static.ampcode.com/cli/0.0.1796616041-g6c715d/amp-darwin-x64"
      sha256 "dd619c52157333067e8c120829d1527fd0e7fef840362c080d8ad265cb7dff0c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796616041-g6c715d/amp-linux-arm64"
      sha256 "05e14fb9954ad3811d95b6452eea727adb65a60f91b0c8bb36c31732be12a4fc"
    else
      url "https://static.ampcode.com/cli/0.0.1796616041-g6c715d/amp-linux-x64"
      sha256 "e6e314b9cb769fed53cd19d5c6c4988692d345a3f4a0af130f2afd54fb394502"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
