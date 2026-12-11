# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.31"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.31/ktb-v0.0.31-aarch64-apple-darwin.tar.gz"
      sha256 "912ad835c945acf9520e9d8759980bdd02af72bf4bf4e34d365b8ae21f5241e6"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.31/ktb-v0.0.31-x86_64-apple-darwin.tar.gz"
      sha256 "554402ca680430c270e034e328324e97bce99174c83ef87dcbfd66d5d336a8b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.31/ktb-v0.0.31-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "81837a6d3e5412ba6ba31a92bc2b5921b758b2fa197073f9399eb00e3b815869"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.31/ktb-v0.0.31-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "78bc0f494304b752096eb922932c5088d73344386bc2f333ca4fc97736cb56e7"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
