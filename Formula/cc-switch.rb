class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.48.tar.gz"
  sha256 "f9afdf2e2baf9901c5e8668c3b311ef3d3dbbe0224535784445dede392f82d41"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.48/CC-Switch-v4.0.48-Linux-arm64.deb", using: :nounzip
      sha256 "4582ddc45e9d28275e00f5ea3e30d483e8d983b540f3268a5fa41ca4e230a6de"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.48/CC-Switch-v4.0.48-Linux-x86_64.deb", using: :nounzip
      sha256 "16a3b5bcaf83c2536cacb25311f5956622f26c822f7a925ce2ea37ee76d7042b"
    end
  end

  def install
    resource("binary").stage do
      system "ar", "x", Dir["*.deb"].first
      system "tar", "-xzf", "data.tar.gz"
      bin.install "usr/bin/cc-switch"
    end
  end

  test do
    assert_predicate bin/"cc-switch", :executable?
  end
end
