class Namo < Formula
  desc "Ultra-lean Rust single-binary local AI assistant runtime & Feishu/Lark daemon"
  homepage "https://github.com/dofy/namo"
  version "2.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dofy/namo/releases/download/v2.0.2/namo-v2.0.2-aarch64-apple-darwin.tar.gz"
      sha256 "a1cb637a52fcf9a9c6d8918d47937da5e6356ec9babaa83b146a4c17d4f249d8"
    end
    on_intel do
      url "https://github.com/dofy/namo/releases/download/v2.0.2/namo-v2.0.2-x86_64-apple-darwin.tar.gz"
      sha256 "5d8cedf02fa1d07508fc3ba6bf8750e918e895ff8e6334e7f7654311b3e169e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dofy/namo/releases/download/v2.0.2/namo-v2.0.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "400d1de89b38fe61204a086a6b7ec10012612bf9badc5b68dba86df0a509b7aa"
    end
    on_intel do
      url "https://github.com/dofy/namo/releases/download/v2.0.2/namo-v2.0.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "255098bcd51935292f9b4f2a993e98b7c0cdfee5695c1c810818be4a5979a8ab"
    end
  end

  def install
    bin.install "namo"
  end

  test do
    assert_match "namo", shell_output("#{bin}/namo version")
  end
end
