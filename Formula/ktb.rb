# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.17"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.17/ktb-v0.0.17-aarch64-apple-darwin.tar.gz"
      sha256 "cbf702e157259bcd63f2bd72285efdada359da2121bb1df933b1f7df25a95e3b"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.17/ktb-v0.0.17-x86_64-apple-darwin.tar.gz"
      sha256 "e40d9eb31f67802d856e2477123f46bc6123bbefe3461807cb440c01f16b63ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.17/ktb-v0.0.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ecdff0aafe6009495f7783d498751116af5b80696eb58a341ff2207fd927b8b"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.17/ktb-v0.0.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c02e389c6f6000400ddb6e176a48ad2a9c9aaae3c34712461b10fdefb22b1516"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
