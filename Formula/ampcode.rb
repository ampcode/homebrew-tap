class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796601654-g6f91b4"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796601654-g6f91b4/amp-darwin-arm64"
      sha256 "6c6b55a087783e9751e2711040f13c378b283d4f9de669e5d2895f23eaf27e4c"
    else
      url "https://static.ampcode.com/cli/0.0.1796601654-g6f91b4/amp-darwin-x64"
      sha256 "a88e7c40bf3a4759ae210109368e8702291228c17d4368ce9e56a93aa6926bf1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796601654-g6f91b4/amp-linux-arm64"
      sha256 "36253d20d0269a76c60d4dd0a8683fc32a932b4ffaa779b3864d3bbc31da6864"
    else
      url "https://static.ampcode.com/cli/0.0.1796601654-g6f91b4/amp-linux-x64"
      sha256 "de1afc36645d80fd1cb9b2174106eeec5540bd507335db5aae4ec5bfe72f3a83"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
