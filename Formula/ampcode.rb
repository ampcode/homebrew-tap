class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796918443-g16645f"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796918443-g16645f/amp-darwin-arm64"
      sha256 "49c61279945bc5413a5b9c1d53465b4792469b6406629cae304b2c84b0a34d1e"
    else
      url "https://static.ampcode.com/cli/0.0.1796918443-g16645f/amp-darwin-x64"
      sha256 "e4289ba2cd95a0a259829b01cd1882fc1bb1a1fec687191daf3589ad1964299b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796918443-g16645f/amp-linux-arm64"
      sha256 "f02419084261fbc0a41385d747a6d01eba651e5b2c81d0d1d4652241821757d9"
    else
      url "https://static.ampcode.com/cli/0.0.1796918443-g16645f/amp-linux-x64"
      sha256 "8f284ac560389ad70f19308bcc0ed5558f291515da6609249ebce12e9f407909"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
