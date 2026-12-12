class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797033668-g03c7eb"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797033668-g03c7eb/amp-darwin-arm64"
      sha256 "888eb5f823fdb1442cc1b26ad38daf480e127495bb1e7d7cfcf693c633ac2694"
    else
      url "https://static.ampcode.com/cli/0.0.1797033668-g03c7eb/amp-darwin-x64"
      sha256 "652531e904f6c82d2d911a9a0609a394c778b1ffd0765222205dc935ed07f3d3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797033668-g03c7eb/amp-linux-arm64"
      sha256 "9980e9c549ea2769f63715e8b62b26f8a0e5266b0dc3635df9be1ba355327bb0"
    else
      url "https://static.ampcode.com/cli/0.0.1797033668-g03c7eb/amp-linux-x64"
      sha256 "d1e514126eeefb87e7ca2b3de2c3329e509077cb88ea8f71a17d307dfe5fc2fe"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
