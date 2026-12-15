class Namo < Formula
  desc "Ultra-lean Rust single-binary local AI assistant runtime & Feishu/Lark daemon"
  homepage "https://github.com/dofy/namo"
  version "2.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dofy/namo/releases/download/v2.0.1/namo-v2.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "ec434dd7642deb49e420909739dd7c6e68b67a8f0607de8f4b9cdf06f6bc6ac2"
    end
    on_intel do
      url "https://github.com/dofy/namo/releases/download/v2.0.1/namo-v2.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "e5ca5241ee189baf0e8e4aede75a4f5f25709d66932eaccc1298f5dec814cc45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dofy/namo/releases/download/v2.0.1/namo-v2.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "179492feaf84e8198b2dddb91a780f759c4aec0ac2e528af7daa9c74bd2c6917"
    end
    on_intel do
      url "https://github.com/dofy/namo/releases/download/v2.0.1/namo-v2.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9fee7fd812ef3c7db5862302cee2bb718a3b21f47e18f00a4a97ad566235c6ab"
    end
  end

  def install
    bin.install "namo"
  end

  test do
    assert_match "namo", shell_output("#{bin}/namo version")
  end
end
