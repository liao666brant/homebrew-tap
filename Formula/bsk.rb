class Bsk < Formula
  desc "Connect AI agents to a real, logged-in Chromium browser"
  homepage "https://github.com/Tencent/BrowserSkill"
  url "https://github.com/Tencent/BrowserSkill/archive/refs/tags/cli-v0.6.0.tar.gz"
  sha256 "e097a4e272970d70336e6910ff5ed49656562afc459dad0622567d57696ea3f4"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/Tencent/BrowserSkill/releases/download/cli-v0.6.0/bsk-v0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4466b7f663fcb68309422d3f3b401e6e615108a2893558eb3b1deefb0435029d"
    end

    on_intel do
      url "https://github.com/Tencent/BrowserSkill/releases/download/cli-v0.6.0/bsk-v0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "59a4ead3ef8ec6e9239a71dd2afc5dd8c8f6a455e08881d78f28778be3ecedb7"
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
