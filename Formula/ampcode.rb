class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798617651-g9ff967"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798617651-g9ff967/amp-darwin-arm64"
      sha256 "56facbf455741d9d24ce51ea53be95564ee05edec04ef310a8271986ed911905"
    else
      url "https://static.ampcode.com/cli/0.0.1798617651-g9ff967/amp-darwin-x64"
      sha256 "4aa830f36ea838cabf249718d49d34ebe9740f56f1413d1f879a0932555b8541"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798617651-g9ff967/amp-linux-arm64"
      sha256 "5838c3e9b6b173ed2aab0ae71fd03c63cea57275d444862a8a17f1c9abd634b8"
    else
      url "https://static.ampcode.com/cli/0.0.1798617651-g9ff967/amp-linux-x64"
      sha256 "5e0a2ffad6c840d5144069208940d924e00758461ae4034e7487f2ac2ab0b7eb"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
