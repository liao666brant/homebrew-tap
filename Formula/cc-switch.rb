class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.60.tar.gz"
  sha256 "a115e7e7d6bdbe229207e14e6f886c050b3b17c024e285bf7daf11b918eff972"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.60/CC-Switch-v4.0.60-Linux-arm64.deb", using: :nounzip
      sha256 "8409c50754e3eb3a5fcb83f665534e5dc48d33aa3575dc2e83cf3c833df469c6"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.60/CC-Switch-v4.0.60-Linux-x86_64.deb", using: :nounzip
      sha256 "d3fefd6ab807e55ba1be1136d3d9d356309f28ca1b653b460046e23ac0d19f02"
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
