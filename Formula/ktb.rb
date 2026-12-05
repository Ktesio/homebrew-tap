# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.24"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.24/ktb-v0.0.24-aarch64-apple-darwin.tar.gz"
      sha256 "0b00854b5f13be907685bc6f732db5f03dfbfd603c3ab66b65e263a1937bd691"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.24/ktb-v0.0.24-x86_64-apple-darwin.tar.gz"
      sha256 "a86b240070da9a613ce368c19154e9c97a4c2fe27a167ea5cc95094fadb3ecd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.24/ktb-v0.0.24-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0c591a226cbb50bc5cddb77c7edbe24e255efe3da54ead7d1b67cb7240fee04f"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.24/ktb-v0.0.24-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b6867596d058dffd72490e4140f8e16aedbbc6c296bd30c1d1d9596f96b13c5f"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
