class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1795968032-gdb44de"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1795968032-gdb44de/amp-darwin-arm64"
      sha256 "881a7b5cb54ffb3da463b104e13b4a56fb5d5e3290cbb5adbecc46ed092c8936"
    else
      url "https://static.ampcode.com/cli/0.0.1795968032-gdb44de/amp-darwin-x64"
      sha256 "3b690ed6cade56cce7e79062bec4f7a5670b61adf326007fc4dccab57f5c641c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1795968032-gdb44de/amp-linux-arm64"
      sha256 "4557cf110d7135f3dc0db08fd7680cb486cbfa85f5c79a3874f5292fdd687358"
    else
      url "https://static.ampcode.com/cli/0.0.1795968032-gdb44de/amp-linux-x64"
      sha256 "b8b4fd5e3946ae2208e25c499b62730ae3c1d438a57aaf02dc643bb8d06723c2"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
