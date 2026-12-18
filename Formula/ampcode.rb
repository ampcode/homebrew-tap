class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797580839-g1c632f"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797580839-g1c632f/amp-darwin-arm64"
      sha256 "aaea91383e346dcf025af8b9327c842465b5a43895ef648aeb60239a13586293"
    else
      url "https://static.ampcode.com/cli/0.0.1797580839-g1c632f/amp-darwin-x64"
      sha256 "448fd481cef6508df9ed4b4e21c1c1f719ebc81c8e5891fdf24d3c821e620952"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797580839-g1c632f/amp-linux-arm64"
      sha256 "40dfbb9d21f6c7b3dd1948287165ca44af1ff36136963f4811a1fdc9de76f4bf"
    else
      url "https://static.ampcode.com/cli/0.0.1797580839-g1c632f/amp-linux-x64"
      sha256 "33b648bd56968c0c3589291bf7b4ff042c669b6ebbd363b3c6f9bd8df75fde22"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
