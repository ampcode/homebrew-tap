class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798804847-ga458a9"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798804847-ga458a9/amp-darwin-arm64"
      sha256 "924537393e935af1ce9383e459c3cc9954c0ce0d87e8f328081de3ab6799f670"
    else
      url "https://static.ampcode.com/cli/0.0.1798804847-ga458a9/amp-darwin-x64"
      sha256 "13baf626ec3428037101ccc48d34d73029bff345f1937093e7be83e71ccaaa46"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798804847-ga458a9/amp-linux-arm64"
      sha256 "23d98e7dc5693e994110a1a4e211ea2520ccd9fac29e0386bf3af1f6781ec66d"
    else
      url "https://static.ampcode.com/cli/0.0.1798804847-ga458a9/amp-linux-x64"
      sha256 "95d4041de752e430252805de4384566105fe52c3d2a3ef1d36646f8c06ed985f"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
