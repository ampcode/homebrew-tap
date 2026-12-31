class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798718440-gc73caf"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798718440-gc73caf/amp-darwin-arm64"
      sha256 "e7b1b9e6516b670d91800047016b25cedb852982b3504f9da94fa17d579faeee"
    else
      url "https://static.ampcode.com/cli/0.0.1798718440-gc73caf/amp-darwin-x64"
      sha256 "c44e19be92a8ee8c28327c4297469295c202c747b6694c7a83a5445f604bed62"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798718440-gc73caf/amp-linux-arm64"
      sha256 "cafbbbcdcd1d2a282d43440e3c98e5510561e837a3fe5090af3cf531c1b6df2b"
    else
      url "https://static.ampcode.com/cli/0.0.1798718440-gc73caf/amp-linux-x64"
      sha256 "4464b3a8d96e43fc680f213ef8820cc8c0b54f9fddf7c5503b8806efd9766d9f"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
