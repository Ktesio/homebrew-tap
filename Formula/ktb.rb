# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.38"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.38/ktb-v0.0.38-aarch64-apple-darwin.tar.gz"
      sha256 "cb292ed6f656a7f40e35eec9e435fd68ebbfbc71263dedfe0e8206e7c429b317"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.38/ktb-v0.0.38-x86_64-apple-darwin.tar.gz"
      sha256 "4443e7e49afbfce62c3ef0c515ebadfd074532016b9074064e5e56b5b0184aa4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.38/ktb-v0.0.38-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ecb3d105f96af87be6a2b54f9929126edb0b93b7df1af38a4f2f3b0ef3f8803"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.38/ktb-v0.0.38-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "18d39e53cb866b9b58526af4c65f70fe421352a19a1f158de51ddf8ed575b4d3"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
