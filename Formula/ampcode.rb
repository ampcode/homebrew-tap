class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797465653-g86823f"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797465653-g86823f/amp-darwin-arm64"
      sha256 "afca5348e26ad0e220ea6c6100e8a9512893af74ab4ab109d9a1254870ac35ad"
    else
      url "https://static.ampcode.com/cli/0.0.1797465653-g86823f/amp-darwin-x64"
      sha256 "b8290aa9c5c79e59393030d6758aa1d8f9b7e737709459f711e08c1465c3fc05"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797465653-g86823f/amp-linux-arm64"
      sha256 "2f85ae2f42a4ad37ae6ed9b54d1f07989a81d2b68f48b8ac44539949e24b244e"
    else
      url "https://static.ampcode.com/cli/0.0.1797465653-g86823f/amp-linux-x64"
      sha256 "0ab307591499911341183e878928a96c3b438f4f0b3cc62ddf8dec3471ffd602"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
