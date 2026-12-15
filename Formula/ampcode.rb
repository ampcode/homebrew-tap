class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797350443-g96fc4e"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797350443-g96fc4e/amp-darwin-arm64"
      sha256 "128a0bdbfc8f48cc69a934914fab3ecd3d0f13281151db451b060c492fd0953d"
    else
      url "https://static.ampcode.com/cli/0.0.1797350443-g96fc4e/amp-darwin-x64"
      sha256 "2b31de6a5353105c4f87c02f08c7b8f7956596506815a2bd193823242400933c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797350443-g96fc4e/amp-linux-arm64"
      sha256 "111e0a3ffc30fa9cd810a3163e17c4689614c993431f4171434f1c14c81d67bb"
    else
      url "https://static.ampcode.com/cli/0.0.1797350443-g96fc4e/amp-linux-x64"
      sha256 "319cf6e8246f887c27f2310fb536b33f578012456fd0c41f2d48e925ab4fcf59"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
