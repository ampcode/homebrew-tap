class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797091246-g5200af"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797091246-g5200af/amp-darwin-arm64"
      sha256 "3543c4d6bbb99af15499273dfa4e666e1e66f8cabb250897b52314beff99fde3"
    else
      url "https://static.ampcode.com/cli/0.0.1797091246-g5200af/amp-darwin-x64"
      sha256 "9911f299c4190746d38319d59b8cf1a59eb645b5b9780afab6f43e0640581b39"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797091246-g5200af/amp-linux-arm64"
      sha256 "cca76a6ae3164a828c50836df3331239c9de4a5fa03609ace8c643a9823284bd"
    else
      url "https://static.ampcode.com/cli/0.0.1797091246-g5200af/amp-linux-x64"
      sha256 "760b3e970976fcba49f7f72f35b0f25fa9b5997d1aec210bbf5efcd2011cadaf"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
