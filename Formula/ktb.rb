# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.34"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.34/ktb-v0.0.34-aarch64-apple-darwin.tar.gz"
      sha256 "b15fbf624bf39309e9b5241ff7e3dbdd47fa515c8fd018b4166955e39498c608"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.34/ktb-v0.0.34-x86_64-apple-darwin.tar.gz"
      sha256 "556c3387c5f522f47c26139c04f1c1862b8cb4cc61a75f8ea13cf8e49326c28b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.34/ktb-v0.0.34-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bafaa27ffa3b741253dc69c63c3659f08087e08cc71cf5b27ed459365de180b5"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.34/ktb-v0.0.34-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b9b485b0980418c6a37180bd8309b3e2158321a52f350a05c49231e17f61180"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
