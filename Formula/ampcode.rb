class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797278439-gee88e8"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797278439-gee88e8/amp-darwin-arm64"
      sha256 "242e50704635d19737f23a37951d4dfea3aa2bfcc4111ce59a744b6f9882b72f"
    else
      url "https://static.ampcode.com/cli/0.0.1797278439-gee88e8/amp-darwin-x64"
      sha256 "fa11eee99b377d7f9fd291550aeaebf540f31837812049dc8f2daec6b37454d7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797278439-gee88e8/amp-linux-arm64"
      sha256 "ca3523197602e32c38f4806f3ea959cb8841c09fc17b9a07aa312e92c321f7e5"
    else
      url "https://static.ampcode.com/cli/0.0.1797278439-gee88e8/amp-linux-x64"
      sha256 "e703e7e2b86df7098a38d539552825b47f87fcc91fdb18a6825ae5711fe6ac4d"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
