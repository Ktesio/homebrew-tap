# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.36"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.36/ktb-v0.0.36-aarch64-apple-darwin.tar.gz"
      sha256 "6a8878f00be35dfaf8268ceb28be17c385430ef88155cce2b58c61fb20ddf016"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.36/ktb-v0.0.36-x86_64-apple-darwin.tar.gz"
      sha256 "2abc8bcb235f6900c770944e91729cecb36d48ffab80634aef5bc01d0adbc0cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.36/ktb-v0.0.36-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b7048c4193a06bde6d9b8fdc96d637d122322a567bcc984449c4e374bbccda6"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.36/ktb-v0.0.36-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "417582343483078c4dbac7d90e7d58ef90d501cf3f9462dd567ade02a3fefce5"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
