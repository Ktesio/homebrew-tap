# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.43"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.43/ktb-v0.0.43-aarch64-apple-darwin.tar.gz"
      sha256 "56b8537a83803a4c5ffba3b82fce2cf0bb0a0f937930ffaf56372cae26468f89"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.43/ktb-v0.0.43-x86_64-apple-darwin.tar.gz"
      sha256 "e06dd1577add8ba922856d6a3cee13273ad6579451f7e19b0d8e3890e8b6a2e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.43/ktb-v0.0.43-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3a45d62379be37a2dc255146cbe8c3ab600dc9f5d12234c0297027597e07b745"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.43/ktb-v0.0.43-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0aba473aeae2d73fcfcdb5e48d381fb51d0337a42f8e737c03079a9fd2a942e6"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
