class Bsk < Formula
  desc "Connect AI agents to a real, logged-in Chromium browser"
  homepage "https://github.com/Tencent/BrowserSkill"
  url "https://github.com/Tencent/BrowserSkill/archive/refs/tags/cli-v0.7.0.tar.gz"
  sha256 "0cba2ffc7d6380367c7b8089378fccb810e20d7ff429d8a6f62c3eedaf4db8b5"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/Tencent/BrowserSkill/releases/download/cli-v0.7.0/bsk-v0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aa8effd82ebd348a1341b867c77784c98e1a704154769bfc0c1ee31919d04ada"
    end

    on_intel do
      url "https://github.com/Tencent/BrowserSkill/releases/download/cli-v0.7.0/bsk-v0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e92f186d2d7ae8948e595e6e48fc5e5f526580c95554339848b7f80209ec8844"
    end
  end

  def install
    resource("binary").stage do
      bin.install "bsk"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bsk --version")
  end
end
