class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798747244-g2af932"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798747244-g2af932/amp-darwin-arm64"
      sha256 "0f469de301d96bb0ab8c4745b4a115411d888c21073635f9a211d89b6217b809"
    else
      url "https://static.ampcode.com/cli/0.0.1798747244-g2af932/amp-darwin-x64"
      sha256 "0dd12099b12612188d3af13e8a8e743a8d862e17852f3a1c9c63d07fa5edfd0e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798747244-g2af932/amp-linux-arm64"
      sha256 "8a70760c44481c4e23af1b100b64b1439b72035f5bb3057d53ff1033adb5707e"
    else
      url "https://static.ampcode.com/cli/0.0.1798747244-g2af932/amp-linux-x64"
      sha256 "ccd70c85a5ca60f88f1344178637ba0255c2936c235bb5852f5ce95d8bb38c90"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
