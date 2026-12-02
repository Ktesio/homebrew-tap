# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.22"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.22/ktb-v0.0.22-aarch64-apple-darwin.tar.gz"
      sha256 "46794b545937c791ea13dfde5fd8516d54e18b070d61a2f8976daaea51035af0"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.22/ktb-v0.0.22-x86_64-apple-darwin.tar.gz"
      sha256 "8363764b78545cb9d212a1a01d8f07f9ce22fd5a5e104eaa7138622a810be193"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.22/ktb-v0.0.22-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "494c98666067601865b69b771721c82841cc310dd8610f5aff063b892f392319"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.22/ktb-v0.0.22-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c2c8d71e6099aea51094dfa9fbbe09fbd1d5ec6ea41bf5e0cb5b7a34cab51d61"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
