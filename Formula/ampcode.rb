class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797753638-g10257f"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797753638-g10257f/amp-darwin-arm64"
      sha256 "5ddd39ae19e67ad8e959eb9f25607a20bb68183f345965ad4ef731779c593503"
    else
      url "https://static.ampcode.com/cli/0.0.1797753638-g10257f/amp-darwin-x64"
      sha256 "1214c693adc08208a1a22667db7fda0c02c2494ec34972c7922b49a5c0cb4031"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797753638-g10257f/amp-linux-arm64"
      sha256 "6d1753afac99c5815c63c391f5314b671f0c7b231eb29f182e45d4c3dede0483"
    else
      url "https://static.ampcode.com/cli/0.0.1797753638-g10257f/amp-linux-x64"
      sha256 "ba61c1baee514888ad99634dbdd0f6f0e16ba252667d9af56137672eff11a527"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
