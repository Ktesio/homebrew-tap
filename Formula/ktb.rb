# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.12"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.12/ktb-v0.0.12-aarch64-apple-darwin.tar.gz"
      sha256 "f1f81d4cbf54a6abc3bfc1e72c60cfb4457624d08906e043d5a70b1b2d41a063"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.12/ktb-v0.0.12-x86_64-apple-darwin.tar.gz"
      sha256 "d060b99407780979955a25f8cb2fdc4171c47808077a806c325f0a7e7afb360d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.12/ktb-v0.0.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5d24c86c971e80b721e6ecfe2324d722dcbfaebbb9dfb0bd666a2c22b420ddc5"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.12/ktb-v0.0.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b553104bac1595545e7be10b76faa3176416f56b6d613905abda5a6f3410b21f"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
