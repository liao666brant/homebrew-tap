class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.45.tar.gz"
  sha256 "d060fbdae66e65eab0513f0c9be93ceafb1139cbdb04e5ec0629b9e07616dd2d"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.45/CC-Switch-v4.0.45-Linux-arm64.deb", using: :nounzip
      sha256 "c99df3cd89d9eaa5d47e853163f8e1285eecc692d95db3ad0138f6e6f41f311f"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.45/CC-Switch-v4.0.45-Linux-x86_64.deb", using: :nounzip
      sha256 "5e83e29cab76106371d0dc6ec35b15f94174b87dc74fc82037f608a626ca7056"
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
