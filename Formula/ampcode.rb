class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797878088-g263bba"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797878088-g263bba/amp-darwin-arm64"
      sha256 "f2bc1d92ea26bc48a0df2336a139be6690a0799da31679f4e975e29c9f6293c0"
    else
      url "https://static.ampcode.com/cli/0.0.1797878088-g263bba/amp-darwin-x64"
      sha256 "7a6c5fa4202781cffe33299bde9ca42d510e3dc8f21717e4f0b53a2a39b424fc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797878088-g263bba/amp-linux-arm64"
      sha256 "e27549aafd93c754a38f877cec9b1e54708681bbeedede7929e307a3c630b6a8"
    else
      url "https://static.ampcode.com/cli/0.0.1797878088-g263bba/amp-linux-x64"
      sha256 "c745dcf1109e5554347e802fa07bfa609af0a599ae3c9a1cfd0917cb33cfc25c"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
