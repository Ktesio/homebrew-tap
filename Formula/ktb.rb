# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.28"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.28/ktb-v0.0.28-aarch64-apple-darwin.tar.gz"
      sha256 "f27a63bc034dff681d855ebd3a4fbbcd73ec426309ae8066de61d3745a25ab7b"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.28/ktb-v0.0.28-x86_64-apple-darwin.tar.gz"
      sha256 "0e1f0d520e399602e243b4e9bb76a428093d5facc41f5140da9c0c78b40106df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.28/ktb-v0.0.28-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cb9b40dd96b0c651ba7e5ae425a2e7ca56787201f962f37e7ce9c3265e6c8b43"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.28/ktb-v0.0.28-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e859eb0121abfba6fa7055f5615bc36189c4c6398fdb06d7ff2af96bef6e4b9"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
