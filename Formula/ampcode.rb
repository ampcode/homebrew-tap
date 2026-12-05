class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796472045-g038341"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796472045-g038341/amp-darwin-arm64"
      sha256 "90c6271705680c94ce77d725637407d4db3e25f96c740c37b08ea2407cdf9d51"
    else
      url "https://static.ampcode.com/cli/0.0.1796472045-g038341/amp-darwin-x64"
      sha256 "302a961566261f435a6c54223bdbcbaed961c056347aafc8313df5e0213845b6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796472045-g038341/amp-linux-arm64"
      sha256 "f938572138aaf9f00d4eea7347830b312fd5c07330f4a45c2c6ec8fd9549d078"
    else
      url "https://static.ampcode.com/cli/0.0.1796472045-g038341/amp-linux-x64"
      sha256 "62d69b4249546b603dc7b2dd32403c082bdc44358eda1a07ac6991ccbca75c7d"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
