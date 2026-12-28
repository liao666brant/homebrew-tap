class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.64.tar.gz"
  sha256 "839b5d7668f4e1e88cb98c0750d4f0dc6727525f2dab366be2e942a46afc3994"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.64/CC-Switch-v4.0.64-Linux-arm64.deb", using: :nounzip
      sha256 "673c0753042efe02074c5e32bf3a47b1d8060ec065cb04993b35e3d68bced768"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.64/CC-Switch-v4.0.64-Linux-x86_64.deb", using: :nounzip
      sha256 "a87363afb526892d883d6a852e15d82c87c692f04bc57d0fb0dff7ffd93f9a13"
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
