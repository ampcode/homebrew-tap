class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1795881634-gdb9f00"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1795881634-gdb9f00/amp-darwin-arm64"
      sha256 "1038989db78e68193edee488c9d04794af2e3683a2dab21a5bb73dc08023d6b6"
    else
      url "https://static.ampcode.com/cli/0.0.1795881634-gdb9f00/amp-darwin-x64"
      sha256 "e46ea90e378f9e0491978bcd83f7357a93af686a1f5c42ef39250f5fe7afce8a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1795881634-gdb9f00/amp-linux-arm64"
      sha256 "a5dbf067ee4be9417afef644b16a846df4d7cea6f6b215b69bb82739cfc25082"
    else
      url "https://static.ampcode.com/cli/0.0.1795881634-gdb9f00/amp-linux-x64"
      sha256 "f0f9b9215393bbe1bd9feae63ae64dab5f8ff324366f79845f2a7e3225b4cfff"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
