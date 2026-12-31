class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798704040-gbe0e13"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798704040-gbe0e13/amp-darwin-arm64"
      sha256 "fa58deb8deaf627e43dfdf1a4ae7b758d9bbb42ae21837529f7c06624b8b144e"
    else
      url "https://static.ampcode.com/cli/0.0.1798704040-gbe0e13/amp-darwin-x64"
      sha256 "d5426c78864fa58d668360524f9c817ddcb6f284a33ab300f1515b93d341a2f5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798704040-gbe0e13/amp-linux-arm64"
      sha256 "4395edf38ee39103b7fa87df361a22d438b760a7d975d98b3dbd2369d0ba356e"
    else
      url "https://static.ampcode.com/cli/0.0.1798704040-gbe0e13/amp-linux-x64"
      sha256 "1f97e1b875b96417b12b7934b68da2e19d58477aea60119ff6ae14c72ab0ed41"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
