# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.26"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.26/ktb-v0.0.26-aarch64-apple-darwin.tar.gz"
      sha256 "bb62b9677dbff7b4b7c9d7b9187645a9b7a4571686d9e533f0b390e16dfc88f2"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.26/ktb-v0.0.26-x86_64-apple-darwin.tar.gz"
      sha256 "2c2031d24ab3e30838ef7401b58967e0f120bea928aaea24a84e4cd86cee59f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.26/ktb-v0.0.26-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "625cb72c4c7060dee94db7644689625314310bb1670ae7fbe097914d1139f4dd"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.26/ktb-v0.0.26-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "92f3ff37226cd809fc919235b953cfd9c904be1bc23ee073c6b4dd2670e35b92"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
