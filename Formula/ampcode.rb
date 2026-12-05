class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796457636-g5feeb5"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796457636-g5feeb5/amp-darwin-arm64"
      sha256 "8bab3f32df64987830e8c09ba4f804cf3fa85106ef54bdbc09568a68c2172dcb"
    else
      url "https://static.ampcode.com/cli/0.0.1796457636-g5feeb5/amp-darwin-x64"
      sha256 "97c21f99e8ee45b298dc028da1131c21d1fc4b8bbb39f7a3b9ed494ee48cfc55"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796457636-g5feeb5/amp-linux-arm64"
      sha256 "89414526fbfc8d63d02f3ee7de1f810698a3a9e4de43c113bb426ebf9e607c5e"
    else
      url "https://static.ampcode.com/cli/0.0.1796457636-g5feeb5/amp-linux-x64"
      sha256 "1867522dbd05918357978e474c6c52e7d90734a793327c8b9c6f916610591b4a"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
