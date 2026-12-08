# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.25"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.25/ktb-v0.0.25-aarch64-apple-darwin.tar.gz"
      sha256 "623aabc098b6eb1a41e93a7e5ff1caadbf60f2b7399b6f6df0d7b57b4f8a260d"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.25/ktb-v0.0.25-x86_64-apple-darwin.tar.gz"
      sha256 "7c0d2e441fc99b337b8f72a8fd2b975c85b7ba6b5b67c8dc4cbf35b9029d5758"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.25/ktb-v0.0.25-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b3114e57555f8737ce4c6bf24005f5d6625d8166741283d8ed4847f94d3cda31"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.25/ktb-v0.0.25-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6dd15e7af0408ea57100e27e0927c32667ac4ce6a3d474bb9f42d0ca637b1025"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
