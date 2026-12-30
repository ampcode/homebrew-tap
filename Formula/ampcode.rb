class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798632045-gdea413"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798632045-gdea413/amp-darwin-arm64"
      sha256 "95ffb3c6b7421d47be0175d113ce7a52f9adbe900892bb853022a26911e2bbc3"
    else
      url "https://static.ampcode.com/cli/0.0.1798632045-gdea413/amp-darwin-x64"
      sha256 "1205341b56fd54bb0c7afbf1bb61956bf0c2f996c62664db5d1736d8aca3f9b0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798632045-gdea413/amp-linux-arm64"
      sha256 "5bb808ddbbc1ac4fb859cf48a106cb409109688f324d3510e71066c4e4a1ac47"
    else
      url "https://static.ampcode.com/cli/0.0.1798632045-gdea413/amp-linux-x64"
      sha256 "3cf62c420159c357f1710d2f91644abef57d6de2caef7d2e4ca17a3dae29e586"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
