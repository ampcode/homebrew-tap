class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1795896033-g3a2de8"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1795896033-g3a2de8/amp-darwin-arm64"
      sha256 "6ac17e6c9ca7065846e241fa4fab1324cc5e95b79d7cfbe9e015da65eb1301f2"
    else
      url "https://static.ampcode.com/cli/0.0.1795896033-g3a2de8/amp-darwin-x64"
      sha256 "dd4ea1c9571f7765f110d3dfca0cb50fc3018e37ea82f2cea6cddea49279dc1a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1795896033-g3a2de8/amp-linux-arm64"
      sha256 "637bc65751f78b37dcba2783e92e615a352ce9f4ae76c81edaae08b753e2b592"
    else
      url "https://static.ampcode.com/cli/0.0.1795896033-g3a2de8/amp-linux-x64"
      sha256 "48167a6cece2e28fdf48e1c2920671ca6247ec4ea601f0e5d82b8a297d76c792"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
