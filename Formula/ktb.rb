# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.20"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.20/ktb-v0.0.20-aarch64-apple-darwin.tar.gz"
      sha256 "79614b33077771ce91a6424907d9e8710122da923357ca7b319fbff63a2fd157"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.20/ktb-v0.0.20-x86_64-apple-darwin.tar.gz"
      sha256 "0594df351826cf2c341ea69ce2ae4b9c86376b599c9d7d2a0a3245bc52d53c5a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.20/ktb-v0.0.20-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ecf4ff748347080243e63198de8f3fdab13fb5d73b8ed3facb15653586e641b3"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.20/ktb-v0.0.20-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3120c860ddadd1f799bbd11323d7377e5f2eb40933491fe583be142866302dd5"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
