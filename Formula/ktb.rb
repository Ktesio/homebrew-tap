# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.39"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.39/ktb-v0.0.39-aarch64-apple-darwin.tar.gz"
      sha256 "227db84930c2dea4651d48965879fa8322b9cb004d399a472a9358119db015c8"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.39/ktb-v0.0.39-x86_64-apple-darwin.tar.gz"
      sha256 "2ce9d1c93300cf55729135bb2b276c4df5a85a5336da50007f42f8dfa4704bfa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.39/ktb-v0.0.39-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0a9a099e35a8ba06506a73a4b3954f0e4d176bd02a7a0ec691dfba4244372cd0"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.39/ktb-v0.0.39-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2d5414f14787453b9f0b4b0c284329bd9e597a713d9a5ed7997fa6ba068ade58"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
