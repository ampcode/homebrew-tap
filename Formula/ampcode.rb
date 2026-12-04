class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796371240-g779b68"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796371240-g779b68/amp-darwin-arm64"
      sha256 "d9f88cbcb4fcdfb51857b30b127f296d559e99d6c4e8ff5acebe075a04cd97d2"
    else
      url "https://static.ampcode.com/cli/0.0.1796371240-g779b68/amp-darwin-x64"
      sha256 "16400e881a79f1c69d4c65a19dae1ecf40ddfbd09d11585c8036e74e4e6e9e62"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796371240-g779b68/amp-linux-arm64"
      sha256 "142b4336ba6974a56ed423f891561efc8ec698e6b4143527a1089918b2911b06"
    else
      url "https://static.ampcode.com/cli/0.0.1796371240-g779b68/amp-linux-x64"
      sha256 "0a1abcdd2cd641eec443c8628874dad33bd3f4dd6bf83e54a278040f773753d2"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
