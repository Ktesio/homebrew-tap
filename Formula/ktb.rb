# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.10/ktb-v0.0.10-aarch64-apple-darwin.tar.gz"
      sha256 "f12db9bcec1a75f937e9999c0b09613ee706f985dae9d3d403c185f34bafb72f"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.10/ktb-v0.0.10-x86_64-apple-darwin.tar.gz"
      sha256 "8629135f8a26284fdd2077af11e8775e725c98c75435ac45ebd8bd7422049e27"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.10/ktb-v0.0.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3caa27318fef52e633ec8fdc572033b94e373437e047aa2ca5c7816387059c51"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.10/ktb-v0.0.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "babb315d3578fe04b3c762f8c4c61976530942d34d0893c1bb84e7d5101b71b5"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
