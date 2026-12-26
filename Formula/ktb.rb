# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.40"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.40/ktb-v0.0.40-aarch64-apple-darwin.tar.gz"
      sha256 "c662f6f6e8e606703c37129e9f3009f2934d7ad875556c3a00213f442d4fc354"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.40/ktb-v0.0.40-x86_64-apple-darwin.tar.gz"
      sha256 "d874aa0418958a0e124726c88c46767fff09fd6effd2aef7ffcf51992c287da2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.40/ktb-v0.0.40-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7fdfb21250817881af3f42f8fc20bacc5f92fbad0ac0268549066d323a381dc2"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.40/ktb-v0.0.40-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a93e0c7d3b40594dfbf09fbe392a6768070a2dfb3665f8339cefc429e408f93e"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
