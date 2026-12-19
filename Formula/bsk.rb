class Bsk < Formula
  desc "Connect AI agents to a real, logged-in Chromium browser"
  homepage "https://github.com/Tencent/BrowserSkill"
  url "https://github.com/Tencent/BrowserSkill/archive/refs/tags/cli-v0.7.1.tar.gz"
  sha256 "4200dea0ec1ac6f1dcbd0f84711f85f34972a96043e1d6709bfcc016fb9fbfe3"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/Tencent/BrowserSkill/releases/download/cli-v0.7.1/bsk-v0.7.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cba170d571fed0cd468fa1e0694f88d659b52dc8d4eeabbb2107bc3bc4723e00"
    end

    on_intel do
      url "https://github.com/Tencent/BrowserSkill/releases/download/cli-v0.7.1/bsk-v0.7.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "79e1ef6d86752585430c9baf49abbc3dbce35a6a29b77254c6701be8e49540fe"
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
