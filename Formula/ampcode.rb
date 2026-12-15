class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797364848-ge5f18e"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797364848-ge5f18e/amp-darwin-arm64"
      sha256 "0dbe5f6b23dfb098dbf2b435a91abffa77e1ba849005058e102915d189fc8927"
    else
      url "https://static.ampcode.com/cli/0.0.1797364848-ge5f18e/amp-darwin-x64"
      sha256 "95360bcc69da347cae960c63a495dc616cd13da069f9bb3756ae8b8c7fcaca69"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797364848-ge5f18e/amp-linux-arm64"
      sha256 "ecc309c2b653ca8d61f23bcf48dfac7ebc50590cd737b5e56dc0620c8575719f"
    else
      url "https://static.ampcode.com/cli/0.0.1797364848-ge5f18e/amp-linux-x64"
      sha256 "581176f71b5c872f051c588ec181ba6e7fe4ab1f129fa5157f7bbb99512c6077"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
