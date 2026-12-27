class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798358444-gba1ebc"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798358444-gba1ebc/amp-darwin-arm64"
      sha256 "0f3bdd3a13618981243fa9b86b7d9e3c4dbac21aaf4a031b6de097d30e97144d"
    else
      url "https://static.ampcode.com/cli/0.0.1798358444-gba1ebc/amp-darwin-x64"
      sha256 "9ca340e2174d93a66ad0cd83adbc79b6805374df157a22c113f68ef4644e1085"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798358444-gba1ebc/amp-linux-arm64"
      sha256 "0b1dbc2200d14766d3ff13184b2a544123cb606df3b15933c1b3b68c004c3cad"
    else
      url "https://static.ampcode.com/cli/0.0.1798358444-gba1ebc/amp-linux-x64"
      sha256 "e9b2bce742129f34c0a4f0247546b7083bd8d6be91cca04fad822ca03b0b8618"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
