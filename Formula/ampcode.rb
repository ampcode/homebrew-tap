class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1795910453-g12810b"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1795910453-g12810b/amp-darwin-arm64"
      sha256 "7f11d546ac9c907c080f3efe32e9c750e0bc06e184cc50502a3056ba3f8863d7"
    else
      url "https://static.ampcode.com/cli/0.0.1795910453-g12810b/amp-darwin-x64"
      sha256 "bdb00fe79e4288d31f68c0ac87952dc4ef30f37f0c80ddf1183a92313ad935b8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1795910453-g12810b/amp-linux-arm64"
      sha256 "4fe8dd0c9652dd0727eae6507632def74596145422690b781c92c73305986236"
    else
      url "https://static.ampcode.com/cli/0.0.1795910453-g12810b/amp-linux-x64"
      sha256 "a7bdd62df5a1bb72808c843124d32ab73377f8c030618f5746c6780fc0667b4b"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
