class Hekma < Formula
  desc "Control plane for agent workloads: run, see and steer AI agents"
  homepage "https://github.com/Ktesio/hekma"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Ktesio/hekma/releases/download/v0.12.0/hekma-v0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "3a996e4d6710f45e8f2791c63e70731193ae3fd05c6089bebfc3172f927fae64"
    end

    on_intel do
      url "https://github.com/Ktesio/hekma/releases/download/v0.12.0/hekma-v0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "abc408872197b8333dfa2a7124423e2f7721379ee135a126c622af57239fa83c"
    end
  end

  on_linux do
    url "https://github.com/Ktesio/hekma/releases/download/v0.12.0/hekma-v0.12.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "2e9fa011d8c3748a310637c0d12db75471696697e99bd667da007bec3670df2f"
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
