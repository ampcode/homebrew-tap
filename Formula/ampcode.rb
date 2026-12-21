class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797883240-geaeb9e"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797883240-geaeb9e/amp-darwin-arm64"
      sha256 "07bb4246ca6ede3bec1ea2a659fdfa90089c8cfbb8c41d611679eded92c90a91"
    else
      url "https://static.ampcode.com/cli/0.0.1797883240-geaeb9e/amp-darwin-x64"
      sha256 "d620aa40c7c4e3ed27d6cef682d1fe6c7a9badcf3856fb6e3d4b04760ff8fbe5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797883240-geaeb9e/amp-linux-arm64"
      sha256 "4ba160ddfbeda92048e11c988d2a02baca540157fa29c09a7ceffb3bec3d1d6f"
    else
      url "https://static.ampcode.com/cli/0.0.1797883240-geaeb9e/amp-linux-x64"
      sha256 "2d193c182134c81511fa4b9f5ad706b0d579d5ba8fb1c8c4097ff44ef7b436b0"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
