class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1798905647-g97004f"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798905647-g97004f/amp-darwin-arm64"
      sha256 "0e046ff6a9d713f88726caa1accac5e16b56a9ee2199a68893d858f39f0c9e69"
    else
      url "https://static.ampcode.com/cli/0.0.1798905647-g97004f/amp-darwin-x64"
      sha256 "48eb07726b5f69b4914bbd6ff7e6296033debbd1f85fbaad6b52c309330d7c53"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1798905647-g97004f/amp-linux-arm64"
      sha256 "9e568c4191bec31e3134ed705f64e4a74589ac086d58f6d85647b49d8197b3bb"
    else
      url "https://static.ampcode.com/cli/0.0.1798905647-g97004f/amp-linux-x64"
      sha256 "feddc925dc5a34d855d2e3567cc088d076df74e3231754a31c652ab383c5c149"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
