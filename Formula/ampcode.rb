class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798646444-g22e454"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798646444-g22e454/amp-darwin-arm64"
      sha256 "7ca1089cc4902ce8627b6ed54328422983a473524164dd85baf937e0d5237f78"
    else
      url "https://static.ampcode.com/cli/0.0.1798646444-g22e454/amp-darwin-x64"
      sha256 "b0c2ceceec857f454585b3de7e8395d8a1bb75f896f7110309f221d7211dd002"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798646444-g22e454/amp-linux-arm64"
      sha256 "a14df4a5532604b965cb43dc9a5acc2f6c99919ee27bc2078a74fdbf37b516f1"
    else
      url "https://static.ampcode.com/cli/0.0.1798646444-g22e454/amp-linux-x64"
      sha256 "16625b02d7451025c27436da553876a4d9e0e73ded0b836340918e3618a46d6f"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
