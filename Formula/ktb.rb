# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.7/ktb-v0.0.7-aarch64-apple-darwin.tar.gz"
      sha256 "dd503657f3026954c2f57310ae2831029c3f9f942b9251ec697ebc1f5d333342"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.7/ktb-v0.0.7-x86_64-apple-darwin.tar.gz"
      sha256 "ec1b051928aa24661a2485616bb01ba20df6ac0dd4be7040808b189a3a613fac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.7/ktb-v0.0.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8208288f541f62f0f27c9034247550b2bfe8ca95292ea09d0529af6b2d92e3e9"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.7/ktb-v0.0.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0d85d230045f1b27b40a2b065ecfe6494ffc3bb81ddaf030f1e682e2b49f1820"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
