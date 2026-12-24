class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798128047-g0bc393"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798128047-g0bc393/amp-darwin-arm64"
      sha256 "da483a6ce7c0f57fee4d8dbc30d87c3337572414075506affaf683c1d9c16469"
    else
      url "https://static.ampcode.com/cli/0.0.1798128047-g0bc393/amp-darwin-x64"
      sha256 "56b83af4e3c22337d8e6d688993335dbe0417759e2c9ceade9f76f8024d70722"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798128047-g0bc393/amp-linux-arm64"
      sha256 "84cc755eeca448837f662c71990731245f1ab29c876b0fdffad13e9bbade4b6c"
    else
      url "https://static.ampcode.com/cli/0.0.1798128047-g0bc393/amp-linux-x64"
      sha256 "f3cf8519c51b8c08d30f9a7f36364c3a2a6ac60fd0c6a6caa6c73fced4af2e86"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
