class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.54.tar.gz"
  sha256 "a8b216c60333cfa067fc8048f73010cf45c778ab46c5f522d3792a6252d177c0"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.54/CC-Switch-v4.0.54-Linux-arm64.deb", using: :nounzip
      sha256 "216cb3052f873d19552f57a049d8aa9eb9122e36720a7edf0cd0932e62e29267"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.54/CC-Switch-v4.0.54-Linux-x86_64.deb", using: :nounzip
      sha256 "1f1feb2d6fed447d291e565415f0527ec8daa95b2654985130267c96f37061ad"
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
