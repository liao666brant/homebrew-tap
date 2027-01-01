class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.67.tar.gz"
  sha256 "92206fad2dfb815b79ffda6031c7cdf38c340a6b1ec063628ab87f9d10149100"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.67/CC-Switch-v4.0.67-Linux-arm64.deb", using: :nounzip
      sha256 "d822321312b5193cb9ee113a50a9a84e2702064b22e08ece32b5f1e0335c35be"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.67/CC-Switch-v4.0.67-Linux-x86_64.deb", using: :nounzip
      sha256 "fc0ee230b6b1677ce7420b8b0852416ef81236bb6715ae91db0b0881827cccc6"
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
