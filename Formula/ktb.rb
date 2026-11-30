# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.9/ktb-v0.0.9-aarch64-apple-darwin.tar.gz"
      sha256 "0faaac0c7023c4575bc7278fcae63e8e6808a92e019fabce0116a80a977c0784"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.9/ktb-v0.0.9-x86_64-apple-darwin.tar.gz"
      sha256 "4cbfc825a2e3f58ee61ec824ee1bebe3c94da9d1f0bd29e600ca44067ab727e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.9/ktb-v0.0.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "56e4be5a6cab4384e71b3691200a5e8e6456f0a8d60ff34ff4da5f5f949f5002"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.9/ktb-v0.0.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "392cd5ef78a8e57017771b8eae89ebcca3bab829b79951405fb82f2de5445ecd"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
