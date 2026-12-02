# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.18"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.18/ktb-v0.0.18-aarch64-apple-darwin.tar.gz"
      sha256 "eaf3523ef7c8fed3b6e8563e88f8c7028458f70ec1711acc25fec3488d7f5a12"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.18/ktb-v0.0.18-x86_64-apple-darwin.tar.gz"
      sha256 "5ffc4a6d91624c51585e21e5fb0c4877189aad7315c86f6c6b033d05cceec1b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.18/ktb-v0.0.18-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1d1e7edff75fa9af8a29f94a42bc8e2ed652ae7fdeb1d2ee900bdd6949e94628"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.18/ktb-v0.0.18-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "29469d278499c7cdaac45d7216469a434326eb0d4ef6e9084db0d8c2fe894d4c"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
