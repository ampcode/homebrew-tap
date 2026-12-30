class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798588871-gbf6b7a"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798588871-gbf6b7a/amp-darwin-arm64"
      sha256 "8e7dda5136013176a695efc2db5390499fa61e691e02dbd2c0589b7da9f31e56"
    else
      url "https://static.ampcode.com/cli/0.0.1798588871-gbf6b7a/amp-darwin-x64"
      sha256 "b31781d638409b913c78e900165143a401f4de59cb9287e0331afbd70120bb8b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798588871-gbf6b7a/amp-linux-arm64"
      sha256 "b322bfafe8922480daab7471759ccfab94a7187f13f3a1b835611d3c75b46ec3"
    else
      url "https://static.ampcode.com/cli/0.0.1798588871-gbf6b7a/amp-linux-x64"
      sha256 "2dd80652233046d55e4db5147f2f1302bea59edc9934a8f3a6ef29f7a4b93628"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
