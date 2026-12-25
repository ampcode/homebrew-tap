class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798228844-ge5ef54"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798228844-ge5ef54/amp-darwin-arm64"
      sha256 "c462f2efb729221a80b048fb1b777127b3addc0dbec3bfe9b5e25ee2cb7e6c52"
    else
      url "https://static.ampcode.com/cli/0.0.1798228844-ge5ef54/amp-darwin-x64"
      sha256 "969973a4f5744a8206f0058355fdaa6d5b777dbd7ca56e24a7061b1aa3025311"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798228844-ge5ef54/amp-linux-arm64"
      sha256 "af678a9d7df27a83290db3eadf323438edbc5f474d9cb361e178ce22ceca4abc"
    else
      url "https://static.ampcode.com/cli/0.0.1798228844-ge5ef54/amp-linux-x64"
      sha256 "0f86ab62981eea05ee07e3c99b942853d022167b49c18c630bae713848cac8fd"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
