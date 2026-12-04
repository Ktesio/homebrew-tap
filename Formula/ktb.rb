# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.23"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.23/ktb-v0.0.23-aarch64-apple-darwin.tar.gz"
      sha256 "68d1d4a793be458ba3b19e30fab7d6679cdd327f0d0ea98170db6bb85ed554ff"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.23/ktb-v0.0.23-x86_64-apple-darwin.tar.gz"
      sha256 "03a56bf93222e48107756adc27cbf7166e88fd77bcb69fcdde76bffd091eecbb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.23/ktb-v0.0.23-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4b1ee9c7e138442893e04ef59247d505fbab50b1cb65ff247c27fbadbf7ae9fb"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.23/ktb-v0.0.23-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9010652be6578a6bad8a279cab281274e7fc4f9add47890c7f8ffa3035269623"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
