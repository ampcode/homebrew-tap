class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798156857-g9662e6"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798156857-g9662e6/amp-darwin-arm64"
      sha256 "b8a7e36d4622d490669fe36b05bcc70110b1258d37ed437dba4d59f386aeddd2"
    else
      url "https://static.ampcode.com/cli/0.0.1798156857-g9662e6/amp-darwin-x64"
      sha256 "5df61134c6c065a724b5e23513620a12adc56d6fa5347b66122700dce4e4bf11"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798156857-g9662e6/amp-linux-arm64"
      sha256 "17fccd4e70a3191d87fd88964e989ca4e430d38650cdd8620d3189ef420ed6b5"
    else
      url "https://static.ampcode.com/cli/0.0.1798156857-g9662e6/amp-linux-x64"
      sha256 "f253cc08f6a719d5d9a3cf355dd9ecb6a18d1b0ab2d12823b7cc73498eb52e8f"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
