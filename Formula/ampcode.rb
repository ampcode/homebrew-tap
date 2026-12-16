class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797408042-g74cf27"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797408042-g74cf27/amp-darwin-arm64"
      sha256 "0c740b5157b319a05947234a6914d446959961db17b8855282bc7c9c37257b9f"
    else
      url "https://static.ampcode.com/cli/0.0.1797408042-g74cf27/amp-darwin-x64"
      sha256 "8ef921124dfb79b2ca25ec7385b765994f2362af99a9f74b043216918c2fb20d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797408042-g74cf27/amp-linux-arm64"
      sha256 "64046355d8e9f625960d0b08204961e07b77f4c31b3e5ce87569d5e2e354e317"
    else
      url "https://static.ampcode.com/cli/0.0.1797408042-g74cf27/amp-linux-x64"
      sha256 "6d7221cd5c62288bdbda6b9019d596d1f257b1385e0fd26bb06e8dba4bcc80d6"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
