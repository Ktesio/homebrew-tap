# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.15"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.15/ktb-v0.0.15-aarch64-apple-darwin.tar.gz"
      sha256 "b82fccdbd0763c232552b6f201e2eb086afbd4d503c07b914f429a8a6c3a912a"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.15/ktb-v0.0.15-x86_64-apple-darwin.tar.gz"
      sha256 "ab7c93fb1ca982ed2ba8cbe7c71350968303827eb783647ba19d81b0b7c12843"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.15/ktb-v0.0.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be6a25f754d17281496fe97deec4604158ea08fd20d43e70f1f338870b86b9b0"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.15/ktb-v0.0.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3cf3176b606b9a3e08b7412ff0a67c257fb72a4aecf9a4564f54a2ae04fba5a"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
