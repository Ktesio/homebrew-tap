# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.44"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.44/ktb-v0.0.44-aarch64-apple-darwin.tar.gz"
      sha256 "124dbe8e9be72ede80cea8e950006425a710cc1dcd8846ac88125bec9e24e6b5"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.44/ktb-v0.0.44-x86_64-apple-darwin.tar.gz"
      sha256 "11bdca5b1e12dac42ae8a0e73701b771555067999927edf6f906b18b971293b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.44/ktb-v0.0.44-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b5a4d1e7df4034788c65b8c4c5587c20b9236c7855710f386712556a4ee4e1d"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.44/ktb-v0.0.44-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4e94a5e618a14ed80776af555dc32c714097c4f66895b69dbaf42ce814e4ff3d"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
