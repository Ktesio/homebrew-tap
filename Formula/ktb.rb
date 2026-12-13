# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.35"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.35/ktb-v0.0.35-aarch64-apple-darwin.tar.gz"
      sha256 "a50e1c430fe02b25447edcf57b565a819446c1a1704d3e0835f02390418577ae"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.35/ktb-v0.0.35-x86_64-apple-darwin.tar.gz"
      sha256 "92dab10b1169dbaf63a7b637dd050debee3724d6fe3d4d7d53c43a36dd2ed336"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.35/ktb-v0.0.35-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c232804ac3533ea5cd67f0dbc94f58ae82737220c95b265190851dbea0bf0dba"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.35/ktb-v0.0.35-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b1b50499b60a379aa1d942c622beb7c82ecbeb409f21c78f9ca472932baf4b5"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
