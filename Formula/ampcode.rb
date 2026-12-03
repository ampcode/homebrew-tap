class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796295983-g4bf7d7"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796295983-g4bf7d7/amp-darwin-arm64"
      sha256 "2e350412b644e985f8eeb1f287c303169492053c09b132ac3ed058e20bbf0705"
    else
      url "https://static.ampcode.com/cli/0.0.1796295983-g4bf7d7/amp-darwin-x64"
      sha256 "2aab9a8bc07d7fa25218528b70cb63682cb95f3e5eab6fae47a7ada9b04e0084"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796295983-g4bf7d7/amp-linux-arm64"
      sha256 "a0e311dd7b9dd014334116bb57403bb427b80c6cf21aa8a3038399e2a9d727ee"
    else
      url "https://static.ampcode.com/cli/0.0.1796295983-g4bf7d7/amp-linux-x64"
      sha256 "c9f077727536be288872ad6c4c89ba54c03a83b537a941203c0abd2483496df8"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
