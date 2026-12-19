class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797669077-g4c303e"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797669077-g4c303e/amp-darwin-arm64"
      sha256 "8431a4689730604f66ecb91687ec931e95018dc44795e84744d1d76b1265bbb9"
    else
      url "https://static.ampcode.com/cli/0.0.1797669077-g4c303e/amp-darwin-x64"
      sha256 "2e7bc0b3ce147cc9553b80c6f9e7ee1da55410511e7067c23b0a1136eae88ea9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797669077-g4c303e/amp-linux-arm64"
      sha256 "18579138e384b222180da02343dc07b1652f40aa92e563cf9af59c72e6335b4d"
    else
      url "https://static.ampcode.com/cli/0.0.1797669077-g4c303e/amp-linux-x64"
      sha256 "6d315c9311b021a1efe3a82a32db5cd0312925702ffb3ad496aebf35e0f94b1c"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
