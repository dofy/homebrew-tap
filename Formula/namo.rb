class Namo < Formula
  desc "Ultra-lean Rust single-binary local AI assistant runtime & Feishu/Lark daemon"
  homepage "https://github.com/dofy/namo"
  version "2.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dofy/namo/releases/download/v2.0.3/namo-v2.0.3-aarch64-apple-darwin.tar.gz"
      sha256 "87d394bfd12ea21e4e449ffecf138975ae75b1e474c6e51dfce1c2cbe2adf441"
    end
    on_intel do
      url "https://github.com/dofy/namo/releases/download/v2.0.3/namo-v2.0.3-x86_64-apple-darwin.tar.gz"
      sha256 "8a214e58fdc4c6fb5f2c80e1562e4dd495924619cc578802265ad621a3924fe6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dofy/namo/releases/download/v2.0.3/namo-v2.0.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9b951c10b16ade0a08311941f8085fc0cf173e705a12ac65f81c82949c118391"
    end
    on_intel do
      url "https://github.com/dofy/namo/releases/download/v2.0.3/namo-v2.0.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b42049091d3c6a22f01e5493ef9f08856457d606968d9d0f83b8a65f6a46e21d"
    end
  end

  def install
    bin.install "namo"
  end

  test do
    assert_match "namo", shell_output("#{bin}/namo version")
  end
end
