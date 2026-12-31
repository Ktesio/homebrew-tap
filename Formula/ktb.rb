# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.42"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.42/ktb-v0.0.42-aarch64-apple-darwin.tar.gz"
      sha256 "e06427b3c9a03ad5dba94fd35b386b32d6219b25da5c7ac0a3fdc301dd6dceaf"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.42/ktb-v0.0.42-x86_64-apple-darwin.tar.gz"
      sha256 "ef0937f3bb88d23f5b98839e0a1bcf2fa05d1481a82b8c621b56e5be8616f9f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.42/ktb-v0.0.42-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8895fa93511d595fd1b2d1c9437e23915d66219925f9431ffbed19ebff6eef7e"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.42/ktb-v0.0.42-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c4180e287a8d4c1af54897558e9accdcb9ba73c6302fb07f12e74a565c0734c4"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
