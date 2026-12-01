class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.46.tar.gz"
  sha256 "f1ba6f6da2693bf54ca0746133c1e3b6990f3495044613a117c9fc5e090844c8"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.46/CC-Switch-v4.0.46-Linux-arm64.deb", using: :nounzip
      sha256 "02c378981d84ce3702c99acafe4fe2199b74de09361eca9c93a539dab377ca73"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.46/CC-Switch-v4.0.46-Linux-x86_64.deb", using: :nounzip
      sha256 "a06c056d5457327b439ca7c5d30f85e999a302d48517794f2341b36a94111fa7"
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
