class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797609642-ga1092b"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797609642-ga1092b/amp-darwin-arm64"
      sha256 "d8348daba69d26c7635f68fff60605004a2e55ad1942183d5add54a1562c5ac7"
    else
      url "https://static.ampcode.com/cli/0.0.1797609642-ga1092b/amp-darwin-x64"
      sha256 "2117c4bb531f4aa35529ae88c653708e633c6c89293b6e46b04f58468d1ba765"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797609642-ga1092b/amp-linux-arm64"
      sha256 "58d47d211347d4bf1578ce8d047a94106fa13187517d4e676f51ed5369531c65"
    else
      url "https://static.ampcode.com/cli/0.0.1797609642-ga1092b/amp-linux-x64"
      sha256 "b59daa7091e0577c74b40e687c6d665ace57e29e46396e9c21a8ec2516d7cd7a"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
