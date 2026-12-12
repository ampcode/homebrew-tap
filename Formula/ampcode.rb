class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797062441-ga02fa1"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797062441-ga02fa1/amp-darwin-arm64"
      sha256 "a9820d1946e086b2986cda8e475fc83f39f644f42e95ec5f37b9e7da989e2b02"
    else
      url "https://static.ampcode.com/cli/0.0.1797062441-ga02fa1/amp-darwin-x64"
      sha256 "f87513b0b2a9cb6e70c416c529c4051ebff49bbd2fb8d7fdbb5ab6b028993f02"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797062441-ga02fa1/amp-linux-arm64"
      sha256 "b853bcb49c67c36a98e7bead43868b00e98b4ebf96f262b7213d3f566085e59e"
    else
      url "https://static.ampcode.com/cli/0.0.1797062441-ga02fa1/amp-linux-x64"
      sha256 "e584f9f59f661b09315eee1c3a4981e7af1e0f7e25b3f063a5af951e6967f33d"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
