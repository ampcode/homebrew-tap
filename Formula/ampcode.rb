class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798876844-gdcbf91"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798876844-gdcbf91/amp-darwin-arm64"
      sha256 "470d131dd46534ac28fa0999613db0e8523f02bf4e66f67ce9cc885fdbda1e33"
    else
      url "https://static.ampcode.com/cli/0.0.1798876844-gdcbf91/amp-darwin-x64"
      sha256 "5e3b442f328869189f2b1580a2f1599a156c3e456669c09c20e19f562b6b5b10"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798876844-gdcbf91/amp-linux-arm64"
      sha256 "fbd3240605697c2383a2e64ce88bbe5c4180ad24a13cabe77d1fdb0c8beb44e6"
    else
      url "https://static.ampcode.com/cli/0.0.1798876844-gdcbf91/amp-linux-x64"
      sha256 "4f5281b547e11d437755f2b516c16df9e5816a43c6cf51b0c8bcc37d43a01629"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
