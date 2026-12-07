class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.49.tar.gz"
  sha256 "674709d1375b64e886051e803e73bcf37534a229d54e835eb785775567853b11"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.49/CC-Switch-v4.0.49-Linux-arm64.deb", using: :nounzip
      sha256 "d66a3d614d7bb787d5493fd38a39f4895c0cbdb1d90f1f706ead61eeccab7ba6"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.49/CC-Switch-v4.0.49-Linux-x86_64.deb", using: :nounzip
      sha256 "99ea12380611b7b5fa3bf3096e5e9c466c33c47a41b5a28da01a4164378f0916"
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
