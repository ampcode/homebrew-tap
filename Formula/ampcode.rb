class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796817645-g356eb0"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796817645-g356eb0/amp-darwin-arm64"
      sha256 "47de73379e3a222609d5942fb67e842b5d6c61454612c297d867caf361296c39"
    else
      url "https://static.ampcode.com/cli/0.0.1796817645-g356eb0/amp-darwin-x64"
      sha256 "0f985ee855ee5edf54446a890604d7ec1833ff89d6d0e9eb877eac93bc2220ec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796817645-g356eb0/amp-linux-arm64"
      sha256 "c01247951718286b0d2d8579f4ddb9dc77511357494fe3a1c525eedd7ec568b6"
    else
      url "https://static.ampcode.com/cli/0.0.1796817645-g356eb0/amp-linux-x64"
      sha256 "fbd21ee3f2b431d901a55faad7b93883d9a29b4a2d71160f1abe713ad9baeb70"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
