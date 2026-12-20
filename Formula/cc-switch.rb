class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.59.tar.gz"
  sha256 "812bf2d6714cead6e2d01aa2192ba6112735626a5d31f8a970517e0059eaf4c4"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.59/CC-Switch-v4.0.59-Linux-arm64.deb", using: :nounzip
      sha256 "ad222e33b5d45b084cf29dcee5f407c8a69ceff7bfe2c05f04b7fd097e76f408"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.59/CC-Switch-v4.0.59-Linux-x86_64.deb", using: :nounzip
      sha256 "b91b2b27af612180e56dfb228a07c0c38d767464f910e597dd08e0b620be9167"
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
