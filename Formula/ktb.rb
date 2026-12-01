# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.13"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.13/ktb-v0.0.13-aarch64-apple-darwin.tar.gz"
      sha256 "654bb4b5cc262d09f0c39d750fe0f5a7aefd33a4ca7b3a89de21cf3388340903"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.13/ktb-v0.0.13-x86_64-apple-darwin.tar.gz"
      sha256 "ceb97d31c88c7cf7c4f63b6afcaf57ebc0b72e4ba4107365f86b783116b495e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.13/ktb-v0.0.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "55712e43f9c0d39d747186f62921421d5a5bbcb58d37164053ec39b2a29c1300"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.13/ktb-v0.0.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f55ebf3eb2689f9715661e4a01ad2bf1de8082b720a289a9df27b6feceb55fd4"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
