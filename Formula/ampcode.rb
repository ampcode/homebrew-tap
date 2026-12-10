class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796904055-gcbf9ab"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796904055-gcbf9ab/amp-darwin-arm64"
      sha256 "061ea6adf3a3b08877fd5a040c99ede0f24c49955eebda5b27503304f8723c0f"
    else
      url "https://static.ampcode.com/cli/0.0.1796904055-gcbf9ab/amp-darwin-x64"
      sha256 "bc2f4b7ee54605aecbdd4f926373ab6bd5815dff66a3f3d48e32d26693116dd7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796904055-gcbf9ab/amp-linux-arm64"
      sha256 "168556690bf0ea54a52d4213da5549a0ff5f1ed53f83897c7809b0b4f3222386"
    else
      url "https://static.ampcode.com/cli/0.0.1796904055-gcbf9ab/amp-linux-x64"
      sha256 "3bd953c2362524a7e57535369ea3a4dd7ea3e39ef109ff046f135d22144220ca"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
