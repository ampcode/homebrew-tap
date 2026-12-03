class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796284852-ga6597e"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796284852-ga6597e/amp-darwin-arm64"
      sha256 "5f199056515d6585d0366cea0d286491436d11b71b5081eb6ae7442c83c81a53"
    else
      url "https://static.ampcode.com/cli/0.0.1796284852-ga6597e/amp-darwin-x64"
      sha256 "2eaf0c0eebe0dbe398c27e52d3d1220c5e2884fe4845bdb3c575e3078c553b31"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796284852-ga6597e/amp-linux-arm64"
      sha256 "d7f334a0654c4fc3e86e9e99c7fa7b7e4a11b6f85fc3e5edb26fe74cda9dde75"
    else
      url "https://static.ampcode.com/cli/0.0.1796284852-ga6597e/amp-linux-x64"
      sha256 "69f4bae34606c4e8da841a1652bb4a14961dc0bbb87c34d1e783b094502caab1"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
