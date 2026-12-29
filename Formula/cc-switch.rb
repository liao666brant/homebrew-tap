class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.65.tar.gz"
  sha256 "c77c6483c1c1a9bba47f6f373239655aa53a8b92c8dd7660b41127bba2d3d27b"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.65/CC-Switch-v4.0.65-Linux-arm64.deb", using: :nounzip
      sha256 "6a3f640702e99bb91aaebf5a64901ff5485e12f8fe5ffd3c8dc2d888feb9a3db"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.65/CC-Switch-v4.0.65-Linux-x86_64.deb", using: :nounzip
      sha256 "c378e9d9d37964aab45045eca108d2cdf76c957fdbe770cd677e49e6e63eeac0"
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
