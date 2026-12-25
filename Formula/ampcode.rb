class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798171249-g3ab116"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798171249-g3ab116/amp-darwin-arm64"
      sha256 "96e5b5f77b6da53f197f7c3e0c356319b38b3febd15a58f64961114cc595714e"
    else
      url "https://static.ampcode.com/cli/0.0.1798171249-g3ab116/amp-darwin-x64"
      sha256 "1ab8e5dd8fd158d4e2dbbdd03479cf2d45d1c266247191701b22d19e9acd5719"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798171249-g3ab116/amp-linux-arm64"
      sha256 "ef5c2b5ef73721060003607566baeaa9ea9e9e210977bcc727bdf1eab78d6a29"
    else
      url "https://static.ampcode.com/cli/0.0.1798171249-g3ab116/amp-linux-x64"
      sha256 "f2f9c4865a1f1982574737bd1e6f6d12f0fa177eeba764f8fa2a0507cfb1259c"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
