class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798675260-gbbdf22"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798675260-gbbdf22/amp-darwin-arm64"
      sha256 "8934618ca2bb243f831583aec662a662784decf543786927350ce459274ea15d"
    else
      url "https://static.ampcode.com/cli/0.0.1798675260-gbbdf22/amp-darwin-x64"
      sha256 "7de7990673f05038ec75e50cf8568edc1643bb665c8559ec5dfe4b60308982cf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798675260-gbbdf22/amp-linux-arm64"
      sha256 "4548c998ead879eb2cc0130c8efc12521d99fce8c265be88d475ec7e45d9fc31"
    else
      url "https://static.ampcode.com/cli/0.0.1798675260-gbbdf22/amp-linux-x64"
      sha256 "2c92af511db06bd8eb779c9344a98890c445a38c2e88fce5f38f044a3d368b72"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
