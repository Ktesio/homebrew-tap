# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.19"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.19/ktb-v0.0.19-aarch64-apple-darwin.tar.gz"
      sha256 "9717766302a99e29f215eb3d2b379f8255ca69e97f1fd5138a6882ff092c737e"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.19/ktb-v0.0.19-x86_64-apple-darwin.tar.gz"
      sha256 "544fbe08b2ae3dceee8b536610d37a52fe1479a339be3bbcefa48272c0eda049"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.19/ktb-v0.0.19-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c3a8b2ded040c107e0376f81b549e6f6ec848244227972fc1694291e131d421"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.19/ktb-v0.0.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c807fbc6cb633b935b7e3d579020ee029858cff47583f368c0b04bc8cb85360e"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
