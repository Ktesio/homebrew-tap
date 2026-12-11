# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.32"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.32/ktb-v0.0.32-aarch64-apple-darwin.tar.gz"
      sha256 "1bb5b303c59bbb5edc88bb1f669e4f182dda4fb332866073c22e12742a497c7d"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.32/ktb-v0.0.32-x86_64-apple-darwin.tar.gz"
      sha256 "89ce7705726ba0ee2e9a8f95a3885b0610b1f50937d504edfd63c8e431541799"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.32/ktb-v0.0.32-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "854f3ce2ae1eb9c746346b686e411793eb21195743ebf28bea9774cfdbf0f5c1"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.32/ktb-v0.0.32-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f76ec877973861591a6c5fa04d4cfcaf6f62b2bcf55c72f5e76b1ef123fcf8e"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
