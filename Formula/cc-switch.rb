class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.62.tar.gz"
  sha256 "f5b36dc9197f1a9f016d07a8e7aea595c2d87ce8309886438277e9b9c5f5b651"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.62/CC-Switch-v4.0.62-Linux-arm64.deb", using: :nounzip
      sha256 "c0cf9dfff890d09657a62b7944c03c4a02aff7a98f44f3d6da8234e45bd7cf18"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.62/CC-Switch-v4.0.62-Linux-x86_64.deb", using: :nounzip
      sha256 "6a3e07dccfb9f9ac05202691bc5f599e9f253dab8e16bc7e0f0caf2b97b5478b"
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
