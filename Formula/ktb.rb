# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.21"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.21/ktb-v0.0.21-aarch64-apple-darwin.tar.gz"
      sha256 "28b4a3d98c72f3482d25c626f5095cd6d2044b9c905cf88d518509b1226605dc"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.21/ktb-v0.0.21-x86_64-apple-darwin.tar.gz"
      sha256 "04ed44273636b67ca33f5d6b83af42e2458d87dabad4f2117f58f3582cff2f54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.21/ktb-v0.0.21-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5713cf5e62ada69c1f2e71c7cc381ce5924d4d5e013754951e38bc020bba5d5a"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.21/ktb-v0.0.21-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4610c0c7853d3d97221f0d8d7cc43bd60ca656a10e6fd356d22bf8e0409b5b07"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
