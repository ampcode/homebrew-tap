class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798094559-gf3cbf9"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798094559-gf3cbf9/amp-darwin-arm64"
      sha256 "88b0391bd0296a0daac0b0c1ac51c5e02c4ad69365625d245416b7b3add853dc"
    else
      url "https://static.ampcode.com/cli/0.0.1798094559-gf3cbf9/amp-darwin-x64"
      sha256 "86b96bb87af3607f32bcac615016f2af261db63e8d4bac0003272b4f10871e71"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798094559-gf3cbf9/amp-linux-arm64"
      sha256 "11e41811ee4683e8ca06f73bcee06245a300169f007f2fc75e44b7d0c5f9dfab"
    else
      url "https://static.ampcode.com/cli/0.0.1798094559-gf3cbf9/amp-linux-x64"
      sha256 "700e92f60a29be009b1fca7f120c11504c226c038860762b347e1846be388462"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
