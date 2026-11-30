# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.8/ktb-v0.0.8-aarch64-apple-darwin.tar.gz"
      sha256 "44a003b65d1028ac0dcd61f4f69f13d658da81dc298ffb146044c18af4834853"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.8/ktb-v0.0.8-x86_64-apple-darwin.tar.gz"
      sha256 "6199677f2f0a02445d5d9e7e15c879a6d9ed06ee071e8241f5bc0ebdc736da34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.8/ktb-v0.0.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d3a2cd3ec1320e8ee32f4caa86add95e4752b5eadcfb408ca9a6a3cc060e64f0"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.8/ktb-v0.0.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf60e204a47e231d27a476aeeef626ecb9847a9b341c9d1b78b90a4889dfa6c2"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
