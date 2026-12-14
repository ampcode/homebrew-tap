class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797206464-g2355da"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797206464-g2355da/amp-darwin-arm64"
      sha256 "bed3dc4f28beb4b98ca7b54f5e6b2b2af870f5ff690b47ab7e420dd5da443651"
    else
      url "https://static.ampcode.com/cli/0.0.1797206464-g2355da/amp-darwin-x64"
      sha256 "c769203f3f234174957644614cb34cf3063d2a37e53691fd9ff8c97897ff1d15"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797206464-g2355da/amp-linux-arm64"
      sha256 "610375dbca919f48d2a366dafa33be62aab41f19457703a9ae9b3ef95fd837cd"
    else
      url "https://static.ampcode.com/cli/0.0.1797206464-g2355da/amp-linux-x64"
      sha256 "349a0073392520845b3c26601c0aba1e9169ef288dc14808e926727b294428d7"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
