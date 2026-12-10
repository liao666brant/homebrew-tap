class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.52.tar.gz"
  sha256 "d66a1282f094725162206d5eb776c1b9ec27c4d5a60bca23e105e431fe326c7f"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.52/CC-Switch-v4.0.52-Linux-arm64.deb", using: :nounzip
      sha256 "19028345f0e928613423c30c25452db3470d0ead270672cf188980172d0622c5"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.52/CC-Switch-v4.0.52-Linux-x86_64.deb", using: :nounzip
      sha256 "6b2e67c09b224a2a43b2f8ea35acea2d38a41ca99e452006c7334a9606f3f133"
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
