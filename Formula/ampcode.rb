class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797177637-gd129ff"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797177637-gd129ff/amp-darwin-arm64"
      sha256 "f5d8ccb21443b109baad2f41392205497adb35d0f46c34849b5a2a59e42f2fda"
    else
      url "https://static.ampcode.com/cli/0.0.1797177637-gd129ff/amp-darwin-x64"
      sha256 "b914795d2afd0e6bf7839e251de9ed4461e0db98c4e09d175cf6e61e57517c64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797177637-gd129ff/amp-linux-arm64"
      sha256 "dc8d1399ea48292ec1d496d802cff0636f99b66eb72e524c16f1fd292236fa18"
    else
      url "https://static.ampcode.com/cli/0.0.1797177637-gd129ff/amp-linux-x64"
      sha256 "7064ca2fbe45d3947dfa0e10c84b3a85e65984e8c94434c0ee3ebdc14135f542"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
