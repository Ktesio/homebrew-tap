# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.27"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.27/ktb-v0.0.27-aarch64-apple-darwin.tar.gz"
      sha256 "0a7340a3d509d9fa909b6a5f63ed841f9389d179590551850438bb3f968aa412"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.27/ktb-v0.0.27-x86_64-apple-darwin.tar.gz"
      sha256 "211ab6bd83dc43f7c75fe287f2260b2e6b6771560a686e317e5e1f94766f42f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.27/ktb-v0.0.27-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3b86ced1e4e73cefd4d8c8dc5b6c8e0b35f718bcd12c4b8d19b56042a22f0fd0"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.27/ktb-v0.0.27-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9fc87b248824c1924d264b6a7c21fc0d5e85f5c8f626021fbcaa3d7a566d7f6e"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
