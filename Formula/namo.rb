class Namo < Formula
  desc "Ultra-lean Rust single-binary local AI assistant runtime & Feishu/Lark daemon"
  homepage "https://github.com/dofy/namo"
  version "2.0.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dofy/namo/releases/download/v2.0.8/namo-v2.0.8-aarch64-apple-darwin.tar.gz"
      sha256 "5a7e3c06a3c12c75eeaf7c94861a8012a7a79a4427fb213ad808663097c8d8fe"
    end
    on_intel do
      url "https://github.com/dofy/namo/releases/download/v2.0.8/namo-v2.0.8-x86_64-apple-darwin.tar.gz"
      sha256 "aff40cdcafac2d00bbc27df87793af49b5d48d9897d68ae21074dcee2d6a1d24"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dofy/namo/releases/download/v2.0.8/namo-v2.0.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "42588a47053ba9667835b31ee362e6148fff0a8086d2e566327174a060e07bd6"
    end
    on_intel do
      url "https://github.com/dofy/namo/releases/download/v2.0.8/namo-v2.0.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b70c37edbf4eae1ba829b5902925cc483aa0d673e251c76c360215ec5cf8173f"
    end
  end

  def install
    bin.install "namo"
  end

  test do
    assert_match "namo", shell_output("#{bin}/namo version")
  end
end
