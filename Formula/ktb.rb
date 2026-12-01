# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.16"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.16/ktb-v0.0.16-aarch64-apple-darwin.tar.gz"
      sha256 "35513051911f015533e87f7831e854b01e35ce9a529416c0fd730ff2c50d5787"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.16/ktb-v0.0.16-x86_64-apple-darwin.tar.gz"
      sha256 "aa28d0457659efb5b1b4ffccee00bf557040fac1b5916a81562c3ff371733cd2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.16/ktb-v0.0.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bff7f870b4bd29ee98d63d11b9f3a1c96dde45b0f60fdd454e7a88f7c075fbf7"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.16/ktb-v0.0.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0234b126dd6f739ba4a3c02cc4e62e87a9e39ad8749a66a7189b1830d16ced6"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
