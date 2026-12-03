class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796313654-g9c1bc9"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796313654-g9c1bc9/amp-darwin-arm64"
      sha256 "80dc03b56cd9073c9a6103818cfb369395d0b615d775868448d4bcf0e000da0f"
    else
      url "https://static.ampcode.com/cli/0.0.1796313654-g9c1bc9/amp-darwin-x64"
      sha256 "09a518a91a5a4059ea4755e0ea91a97ccd8ccbc1a6b266ec749b2773f578327b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796313654-g9c1bc9/amp-linux-arm64"
      sha256 "f7b47040c041add7b7698d0fb42adf516d32cd48a9aac83a658678a3a5b0c9b5"
    else
      url "https://static.ampcode.com/cli/0.0.1796313654-g9c1bc9/amp-linux-x64"
      sha256 "fedfce81b11b5448109044cc9c1885438774d2f2371786e64a2dec4f0a37397b"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
