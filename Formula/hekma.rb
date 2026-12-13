class Hekma < Formula
  desc "Control plane for agent workloads: run, see and steer AI agents"
  homepage "https://github.com/Ktesio/hekma"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/hekma/releases/download/v0.13.0/hekma-v0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "e67d50edf106af6945290bf3927fd486badf7c69e4f05303da7b17d866bb1889"
    end

    on_intel do
      url "https://github.com/Ktesio/hekma/releases/download/v0.13.0/hekma-v0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "19be01a960da6b41da25364c8fec68976418b190ac7f9f46ab940b1e7b69af2c"
    end
  end

  on_linux do
    url "https://github.com/Ktesio/hekma/releases/download/v0.13.0/hekma-v0.13.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "1db07e7e317793380022a97e7031aaf924f30141d4ba7a032e3bfbd9a8245305"
  end

  def install
    bin.install "hekma"
    bin.install "hkm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hekma --version")
    assert_match version.to_s, shell_output("#{bin}/hkm --version")
  end
end
