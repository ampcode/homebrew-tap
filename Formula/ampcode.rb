class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798142443-ge52288"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798142443-ge52288/amp-darwin-arm64"
      sha256 "55adc3ebe54cc2c2480062e5070bd649b0fb9dbfb3b9c362a08bd6ce4f8b834d"
    else
      url "https://static.ampcode.com/cli/0.0.1798142443-ge52288/amp-darwin-x64"
      sha256 "05cdafe1416dc54275c038a6402c3d23eb699319e846d372d1b6118bad11fe5c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798142443-ge52288/amp-linux-arm64"
      sha256 "91f6c8671b95a7399cd4176952566ca9f4ad2c69ad2fd1d92ee3c386126b5560"
    else
      url "https://static.ampcode.com/cli/0.0.1798142443-ge52288/amp-linux-x64"
      sha256 "fa953bb73240ec09c73b56d644c1644f780c2b0b80efa8b058a7db5eb952d310"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
