class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798139913-g804770"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798139913-g804770/amp-darwin-arm64"
      sha256 "981e361c5e0a416d5a5cca69065ded7c71ddc2a5d1891a919c9e3972fae89a96"
    else
      url "https://static.ampcode.com/cli/0.0.1798139913-g804770/amp-darwin-x64"
      sha256 "85243ce63cf7d4b1925b9c224fcda756154b6b9ba2efc7d54bf612c0e0c4f2ad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798139913-g804770/amp-linux-arm64"
      sha256 "0ba6bfe2782708d62f3d384c94ec07dc37d313d9e5014dfa953746de8db5aad2"
    else
      url "https://static.ampcode.com/cli/0.0.1798139913-g804770/amp-linux-x64"
      sha256 "6d2c9f61abf69fae1a32a6cb6d8f9089b7276dd3869f4b9110e4414f31808b37"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
