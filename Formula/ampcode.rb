class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1796414441-g59aa73"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796414441-g59aa73/amp-darwin-arm64"
      sha256 "dcdc07e9d179fdaf93a5e8a1a03a5ae217dcd0b1a798947d59cc2df02595bb94"
    else
      url "https://static.ampcode.com/cli/0.0.1796414441-g59aa73/amp-darwin-x64"
      sha256 "1f1a8a7c0931c0aac742418b2f25c9cd606a6f64da766fda3fb7a524954358f8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1796414441-g59aa73/amp-linux-arm64"
      sha256 "30d79f41352cea4a7577c4406d8dbad00d092cde69bdc82136efab2765c35195"
    else
      url "https://static.ampcode.com/cli/0.0.1796414441-g59aa73/amp-linux-x64"
      sha256 "a7fb14ff07a7e3f10c98fc5be051290fc18431d950b91297ce4db9613cb4931c"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
