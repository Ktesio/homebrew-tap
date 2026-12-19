# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.37"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.37/ktb-v0.0.37-aarch64-apple-darwin.tar.gz"
      sha256 "66501cb41b55ea44f1845e6edef501dcb57f7bf747e189956c7df2441aeb38fb"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.37/ktb-v0.0.37-x86_64-apple-darwin.tar.gz"
      sha256 "87ba4f7f1d870f7fa0702745d58863233b70b1c25252875770a8b00979281a89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.37/ktb-v0.0.37-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "219b015624fa855b58f8d8c8762b482a89a425089f23d36e6a1e4de6dc31a267"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.37/ktb-v0.0.37-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "36827bd938e3ce284f7760c5aeb847ec4d10c77141a19d0b8726d0ed58614ba3"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
