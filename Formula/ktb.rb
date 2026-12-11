# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.30"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.30/ktb-v0.0.30-aarch64-apple-darwin.tar.gz"
      sha256 "3d7c38760f1c7cf78c5e9f27e3cb135bae382ba08023dd07f8f20bd864e920bb"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.30/ktb-v0.0.30-x86_64-apple-darwin.tar.gz"
      sha256 "dc5faa0257317382a0f289df80e222556259ac2fc036c794713b36883310b829"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.30/ktb-v0.0.30-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "37853dcc49e1be359853fad395ec3d6b162dc971a817fd48a7a13432c29e6d45"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.30/ktb-v0.0.30-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e84cc860776483939b27d891ebf00ffcc0be989e2ef85efc0588c3615bfe5213"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
