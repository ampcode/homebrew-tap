class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798488040-g0490f4"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798488040-g0490f4/amp-darwin-arm64"
      sha256 "23a3ac64bf65c1583e06f0e014864dcd9fb8c4edf1c929fc7b3a9fb84a5336d3"
    else
      url "https://static.ampcode.com/cli/0.0.1798488040-g0490f4/amp-darwin-x64"
      sha256 "3ede6cf6ba53e824396c036291c9ea800639393df6bb7dfe7d9526fe252c971b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798488040-g0490f4/amp-linux-arm64"
      sha256 "d11b57fc47626b2759a2d93836f242d11b0f1f07582963e971116aa6999f146d"
    else
      url "https://static.ampcode.com/cli/0.0.1798488040-g0490f4/amp-linux-x64"
      sha256 "8f1308184abb4af215afa0fe354e19da8cbc8d35bcfb02d2807521c497e79c79"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
