# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.14"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.14/ktb-v0.0.14-aarch64-apple-darwin.tar.gz"
      sha256 "9ce84f4717ff183dcb4f3782abdb636ba736c633daa037463182d0255465b6b0"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.14/ktb-v0.0.14-x86_64-apple-darwin.tar.gz"
      sha256 "5b15ca95b38f7c42384f701cccfa83f55bcfdbdd7bcbb7c2217ce02fe4af914b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.14/ktb-v0.0.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2dda8fda8f3435ee82304c5ea645535aa6edf2722588ab2c8bf0cfafdb6dcf8f"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.14/ktb-v0.0.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0a8d759edc1c3ce2afb62c522a33f4c4acb56b9d7f899d89339ea15d85e59337"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
