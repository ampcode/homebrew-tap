class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797235239-gac8c7a"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797235239-gac8c7a/amp-darwin-arm64"
      sha256 "4d1fc6c8e06f33b500537d752f34df4c051a4d3a6b8792736d100c04ac67f8e9"
    else
      url "https://static.ampcode.com/cli/0.0.1797235239-gac8c7a/amp-darwin-x64"
      sha256 "e7fccc7c75175d7bd65f1d90f9027ac5d50119f6a9ce5c0ae3d3882ab55edb07"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797235239-gac8c7a/amp-linux-arm64"
      sha256 "b6772a6350ef092dcfe0cf2110ca2b07ce8299c379c4e571f5847cfb2135674c"
    else
      url "https://static.ampcode.com/cli/0.0.1797235239-gac8c7a/amp-linux-x64"
      sha256 "f79ce531c0acac00897d0d8d2838529a0d612e7956d8262df571804123148030"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
