class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797681644-gfa46c7"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797681644-gfa46c7/amp-darwin-arm64"
      sha256 "bd9578d6d6f6910e513d17099efe3d1ec805cacc98444fdb3161032dde5f4429"
    else
      url "https://static.ampcode.com/cli/0.0.1797681644-gfa46c7/amp-darwin-x64"
      sha256 "ef7f183fee9f4966326c49918b6c2358befbcd44b51480618521e81eb65eb4bc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797681644-gfa46c7/amp-linux-arm64"
      sha256 "014acc2711cbb5c673c90dd6f0a1d7d70a5f84f71aee9fe8a5eec2cfefb9128f"
    else
      url "https://static.ampcode.com/cli/0.0.1797681644-gfa46c7/amp-linux-x64"
      sha256 "acbffb545e1a8c0286f8a6ecbfa97f37ce4c7b76f9983750470585006eef0875"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
