class Namo < Formula
  desc "Ultra-lean Rust single-binary local AI assistant runtime & Feishu/Lark daemon"
  homepage "https://github.com/dofy/namo"
  version "2.0.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dofy/namo/releases/download/v2.0.6/namo-v2.0.6-aarch64-apple-darwin.tar.gz"
      sha256 "eee8651596b65d88b762d78f91cc8ae8c186df0599ae630576479a6ea9e16dfa"
    end
    on_intel do
      url "https://github.com/dofy/namo/releases/download/v2.0.6/namo-v2.0.6-x86_64-apple-darwin.tar.gz"
      sha256 "f9243902074a76077a0869b7b56197f935464a026aee3c9688d6dc677c4e239f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dofy/namo/releases/download/v2.0.6/namo-v2.0.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e1d1e3adbaf9c5428888837aae6001e379cc8a0879df511ab7305329272f25dd"
    end
    on_intel do
      url "https://github.com/dofy/namo/releases/download/v2.0.6/namo-v2.0.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6a20bf87dd41ec2baac5dfb8114c62d099b397013e36e7990af6bd08745d1a59"
    end
  end

  def install
    bin.install "namo"
  end

  test do
    assert_match "namo", shell_output("#{bin}/namo version")
  end
end
