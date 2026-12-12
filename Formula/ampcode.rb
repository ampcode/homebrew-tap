class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797048047-g7d2a6d"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797048047-g7d2a6d/amp-darwin-arm64"
      sha256 "aa2e0f98b8358752840900c16182a47dbf35c0375186936266de7c21cfcca0af"
    else
      url "https://static.ampcode.com/cli/0.0.1797048047-g7d2a6d/amp-darwin-x64"
      sha256 "4b0cfcdec5612aaded6920823fa9a20bc1176bb7cb2b229d97b8b236190be4d4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797048047-g7d2a6d/amp-linux-arm64"
      sha256 "09ff866d164c8e315e017ee60a3e4911e73469bff0f66063fd1652acc2f8e095"
    else
      url "https://static.ampcode.com/cli/0.0.1797048047-g7d2a6d/amp-linux-x64"
      sha256 "60870ef3d5bf35653c02f0946f064d181147c06eec5ee667cbe6a28f78ab353a"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
