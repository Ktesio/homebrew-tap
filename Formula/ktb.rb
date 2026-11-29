# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.6/ktb-v0.0.6-aarch64-apple-darwin.tar.gz"
      sha256 "791497b80a7a89be4fd1168cddd34cfbd8e82380409e3fa704907d1b4d6e7930"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.6/ktb-v0.0.6-x86_64-apple-darwin.tar.gz"
      sha256 "bc37493390ca975feb3c3e3b52d94e3d74d507d56b5b931ac3116d8fb89bd5d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.6/ktb-v0.0.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "28470de8558cbd1a2601e50be1ff66a3c097de5a9b1aab143b8a879099876002"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.6/ktb-v0.0.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1851f82e1d2dcf8b4767de76f9f6bedc41cc64e4c60d039d390242ebc66fe97b"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
