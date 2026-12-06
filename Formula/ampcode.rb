class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796544052-gbc7ca7"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796544052-gbc7ca7/amp-darwin-arm64"
      sha256 "1e0aaf8349196ac2023e3f254fcb825181338ff0d53020cd684994e91a81f71a"
    else
      url "https://static.ampcode.com/cli/0.0.1796544052-gbc7ca7/amp-darwin-x64"
      sha256 "b4d481dbcb834cbee16936c05a0237f1aef9c9dc97a6e2f900c2ec51e9cb69c6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796544052-gbc7ca7/amp-linux-arm64"
      sha256 "96932a8e0fe371f2f0da68a04679ffe12374bdc05e2458dde2acd8c9a3e7391a"
    else
      url "https://static.ampcode.com/cli/0.0.1796544052-gbc7ca7/amp-linux-x64"
      sha256 "d9fcf4c4d80c20913cefe945be7bcd0112db66ee4905c291ee4772db75ff71eb"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
