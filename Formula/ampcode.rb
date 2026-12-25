class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798185640-g7ad30a"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798185640-g7ad30a/amp-darwin-arm64"
      sha256 "1441f235765e61daf55fe1665d48e94deb1dc095d21d70f4be7be1fc01acc44a"
    else
      url "https://static.ampcode.com/cli/0.0.1798185640-g7ad30a/amp-darwin-x64"
      sha256 "94a44b1d3570969a5074395e22d7c7248c27e1ad88569bb1ddab012b597d0d08"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798185640-g7ad30a/amp-linux-arm64"
      sha256 "354fc912efa181cf595c231aa2a586b81cfd7135dea45fd4c6b58e916cd02ee6"
    else
      url "https://static.ampcode.com/cli/0.0.1798185640-g7ad30a/amp-linux-x64"
      sha256 "1745cc3f57054a85c37f8f7310cf83efea4799f61e709afadb347bfb0a295098"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
