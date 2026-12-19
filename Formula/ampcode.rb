class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797638455-g7eb078"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797638455-g7eb078/amp-darwin-arm64"
      sha256 "b85afbe69148ff9e174b749cab20a954f8c88ad7f65d743591c2ffb65bb1fa8c"
    else
      url "https://static.ampcode.com/cli/0.0.1797638455-g7eb078/amp-darwin-x64"
      sha256 "6a537c32715c7bef94cfd3bc2f9f69fd2db0fb54668f7019e523fe1a26889a17"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797638455-g7eb078/amp-linux-arm64"
      sha256 "feea06c53d0e8d270aa0ed0cdf0462c3fa796941a781f13b29e5619942d40483"
    else
      url "https://static.ampcode.com/cli/0.0.1797638455-g7eb078/amp-linux-x64"
      sha256 "a5d470958668a1bcc12e1eea35bcdc9048ae7f6b1e21f1bf0c8ab6fc3422acd2"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
