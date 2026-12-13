class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797134443-g419ea7"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797134443-g419ea7/amp-darwin-arm64"
      sha256 "1dd6f83c69b0e5e37bd2d2d20e5e24688677d455b54d3c760cf9a6efd2c073cf"
    else
      url "https://static.ampcode.com/cli/0.0.1797134443-g419ea7/amp-darwin-x64"
      sha256 "a649c1c66b08d4e02f20172f34f559e5cbf33113b6babb3a83c7f216ac83ec71"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797134443-g419ea7/amp-linux-arm64"
      sha256 "cb70c23a07417b0a3861168bac8e54ff206c805fecd73ef57fd4f922f85ac160"
    else
      url "https://static.ampcode.com/cli/0.0.1797134443-g419ea7/amp-linux-x64"
      sha256 "763e27e41ad1415cd64b35107a883627bcb6d3f2aeeb38abf6438e8548b3c273"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
