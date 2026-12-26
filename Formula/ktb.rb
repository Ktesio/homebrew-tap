# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.41"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.41/ktb-v0.0.41-aarch64-apple-darwin.tar.gz"
      sha256 "b969e551d208b61352b9cf7c054a18819a8303c80e28477449fdef117b2468ad"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.41/ktb-v0.0.41-x86_64-apple-darwin.tar.gz"
      sha256 "8d08043c65e214f26f997e4b15f706c8682a6028ae4c8e7e9b4bf9d16913dd03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.41/ktb-v0.0.41-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c76d917633ccaadb39da4d198a97c84825ec36836c10d0168760ff0f1570736a"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.41/ktb-v0.0.41-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "062ef5ddbe91ee259e7f776627e53a26a0e1ad1ab9209cf0466a09f7146421dc"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
