class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797451238-g7e537c"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797451238-g7e537c/amp-darwin-arm64"
      sha256 "0fb7777fb8a74db47d46ff9ea1065041d4050a29ce2aafda875990559a42ecbe"
    else
      url "https://static.ampcode.com/cli/0.0.1797451238-g7e537c/amp-darwin-x64"
      sha256 "bf923b0783f9692d849e7c513b5cd8f69df99fddb61af831146409ecf0d76917"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797451238-g7e537c/amp-linux-arm64"
      sha256 "353fb56a9c142f159c61aca9993ce9191b023ddfbb7ab4d86a23342766683b88"
    else
      url "https://static.ampcode.com/cli/0.0.1797451238-g7e537c/amp-linux-x64"
      sha256 "d8766ef9a9987a81be4c6b090efc73ac5f5ebb4b73d0b0e087c1767d4e003d83"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
