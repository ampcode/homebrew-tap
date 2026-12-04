class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796356840-gef8b1b"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796356840-gef8b1b/amp-darwin-arm64"
      sha256 "f9b3ba098de9a1f11bc643f26a983674fb0bc5b80c1a19ccdf0f5fa3c0aee76a"
    else
      url "https://static.ampcode.com/cli/0.0.1796356840-gef8b1b/amp-darwin-x64"
      sha256 "1f0e1d439a8613bc15fdd5ab9d5b7b605347755c46ae82ecb06fc9b387a02b8a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796356840-gef8b1b/amp-linux-arm64"
      sha256 "3980421af96c55659025cf583be8da2191d4a31b23f74e2665fa61758c585534"
    else
      url "https://static.ampcode.com/cli/0.0.1796356840-gef8b1b/amp-linux-x64"
      sha256 "d1d93c18a43014acd58efa2907031faaf8accd83847c5053750b9b0ec0fa316e"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
