# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.11"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.11/ktb-v0.0.11-aarch64-apple-darwin.tar.gz"
      sha256 "e5a8babed756b9ed474a7187c240177a9db17bca3d64a398a11df34dbd6c25d2"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.11/ktb-v0.0.11-x86_64-apple-darwin.tar.gz"
      sha256 "1ae009f14ef5e99a9f876574deceded33f32876c124545eca96807f0a91ef6d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.11/ktb-v0.0.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f4a99e7afce8f0782ec91e89985e90f5a92acb7976de8167aa79d8455a96562e"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.11/ktb-v0.0.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a006b3c2ab07471648254e9faca88edcd8cb30fc8c5123addb18242f72c716b"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
