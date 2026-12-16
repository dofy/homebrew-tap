class Namo < Formula
  desc "Ultra-lean Rust single-binary local AI assistant runtime & Feishu/Lark daemon"
  homepage "https://github.com/dofy/namo"
  version "2.0.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dofy/namo/releases/download/v2.0.5/namo-v2.0.5-aarch64-apple-darwin.tar.gz"
      sha256 "e1e983f6223521099fb1fbc4b5b8c4490b6f7488ea73302a63ba8cdeea2b5e73"
    end
    on_intel do
      url "https://github.com/dofy/namo/releases/download/v2.0.5/namo-v2.0.5-x86_64-apple-darwin.tar.gz"
      sha256 "9b5d8e86ab7834e442b956ed4c31130a4150fce3c806a14f2e10a2b859d6f586"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dofy/namo/releases/download/v2.0.5/namo-v2.0.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eb7fc743c2b314c145894e24d7f99a96e963c94d1c3a736bba0ed102aa4a7326"
    end
    on_intel do
      url "https://github.com/dofy/namo/releases/download/v2.0.5/namo-v2.0.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b89569544c00bb9e23142ac6cfaee026ceda879b68796b3314e7fe2dfd8b7c88"
    end
  end

  def install
    bin.install "namo"
  end

  test do
    assert_match "namo", shell_output("#{bin}/namo version")
  end
end
