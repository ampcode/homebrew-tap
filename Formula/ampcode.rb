class Ampcode < Formula
  desc "CLI for Amp, the frontier coding agent"
  homepage "https://ampcode.com/"
  version "0.0.1797242262-g03eae9"
  license :cannot_represent

  livecheck do
    url "https://static.ampcode.com/cli/cli-version.txt"
    regex(/^(.+)$/i)
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797242262-g03eae9/amp-darwin-arm64"
      sha256 "618f1f292639c8d4523efabe47116d11e888c174be5574c56329043547117157"
    else
      url "https://static.ampcode.com/cli/0.0.1797242262-g03eae9/amp-darwin-x64"
      sha256 "951ee1f32c24ee0db1fdf29c48e3bf865d572482cc694067083a0527599084ff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://static.ampcode.com/cli/0.0.1797242262-g03eae9/amp-linux-arm64"
      sha256 "e2d123e0eadafc0d9c20e95a3636aa6ffd1209bf74e5661f043e42303c3b17af"
    else
      url "https://static.ampcode.com/cli/0.0.1797242262-g03eae9/amp-linux-x64"
      sha256 "c95742e9d968f2ad49887283858de876958a14ea777cb9bb467237e6bfec6549"
    end
  end

  def install
    bin.install Dir["amp-*"].first => "amp"
  end
end
