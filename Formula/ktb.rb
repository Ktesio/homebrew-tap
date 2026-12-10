# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.29"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.29/ktb-v0.0.29-aarch64-apple-darwin.tar.gz"
      sha256 "0c792eceebb0ef3748fccc6d84877176f1c125898a6caffe8a63334bafcb4f46"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.29/ktb-v0.0.29-x86_64-apple-darwin.tar.gz"
      sha256 "91254cee70c4bdd346b64cff5fa23d3c5a5a74d2fa6319257052007a921de2d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.29/ktb-v0.0.29-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c9b6cf30f9ec8ddf119b7c32273c028a70a7f77033394d0932e9beca48ff0d5c"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.29/ktb-v0.0.29-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c1232bcc192d0d55de53853a48eec46ddb43761ced435a010d6da8fc364e1a7"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
