# Written by the release workflow in Ktesio/build. Edits here are overwritten.
class Ktb < Formula
  desc "Memory, context, model routing and verification for AI coding agents"
  homepage "https://github.com/Ktesio/build"
  version "0.0.33"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.33/ktb-v0.0.33-aarch64-apple-darwin.tar.gz"
      sha256 "ba9d9986fbd8576dac22681bedf40f047216ca80071bc0252bb03819e2e68828"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.33/ktb-v0.0.33-x86_64-apple-darwin.tar.gz"
      sha256 "8c13168a7fb8db110ea8915ab29897834eba607ed0b9d2fdb9f12d8b09e4c600"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Ktesio/build/releases/download/v0.0.33/ktb-v0.0.33-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "29bb18ec737df8f092e2615d8dbc127c44634e8310a39c5d5bcdbfa94e5ab383"
    end
    on_intel do
      url "https://github.com/Ktesio/build/releases/download/v0.0.33/ktb-v0.0.33-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "386a6519528594c35bc77c27d4fb4703a2697cffa64bbd227cfd97fb3bb98c32"
    end
  end

  def install
    bin.install "ktb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ktb --version")
  end
end
