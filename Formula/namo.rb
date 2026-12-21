class Namo < Formula
  desc "Ultra-lean Rust single-binary local AI assistant runtime & Feishu/Lark daemon"
  homepage "https://github.com/dofy/namo"
  version "2.0.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dofy/namo/releases/download/v2.0.7/namo-v2.0.7-aarch64-apple-darwin.tar.gz"
      sha256 "fe2b97bf2282743e55352aaca2f753fe922c132b4ce652950c9cc23baa0035aa"
    end
    on_intel do
      url "https://github.com/dofy/namo/releases/download/v2.0.7/namo-v2.0.7-x86_64-apple-darwin.tar.gz"
      sha256 "27071550394417de110bc7de8cea0a931aafb138b7462a4bcfb3f112e72f0d50"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dofy/namo/releases/download/v2.0.7/namo-v2.0.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "39a9bdc78773ea73ef356387f40aaddb682e5825d25b4240f0cad894925e0c5e"
    end
    on_intel do
      url "https://github.com/dofy/namo/releases/download/v2.0.7/namo-v2.0.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8094760a2f4969f2b59848281dc39cbbfb4638b0b791b8af5b43a6cd90473575"
    end
  end

  def install
    bin.install "namo"
  end

  test do
    assert_match "namo", shell_output("#{bin}/namo version")
  end
end
