class Namo < Formula
  desc "Ultra-lean Rust single-binary local AI assistant runtime & Feishu/Lark daemon"
  homepage "https://github.com/dofy/namo"
  version "2.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dofy/namo/releases/download/v2.0.4/namo-v2.0.4-aarch64-apple-darwin.tar.gz"
      sha256 "caf402b0d67f779997331e15e90349bbbb1d27a1b03a59a39acb64dca8c7da58"
    end
    on_intel do
      url "https://github.com/dofy/namo/releases/download/v2.0.4/namo-v2.0.4-x86_64-apple-darwin.tar.gz"
      sha256 "96b5f60abc8b1d4c2c5a93562adfd50d4c13a4c5f4406626953e96260e8d22b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dofy/namo/releases/download/v2.0.4/namo-v2.0.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "368a58115d5b65853ce1d34c4c449b3c9b067875a1370ff94eafba7a95b120cd"
    end
    on_intel do
      url "https://github.com/dofy/namo/releases/download/v2.0.4/namo-v2.0.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fccab84ddac8d8fc23f81d92453cc9989125d7ab42bb1a920b7b156ef61da88e"
    end
  end

  def install
    bin.install "namo"
  end

  test do
    assert_match "namo", shell_output("#{bin}/namo version")
  end
end
