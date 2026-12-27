class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.63.tar.gz"
  sha256 "bd9bfa73c7e7995b24937b7be2d09d1d784f730f79fb738d3509f3fdf8d7acf9"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.63/CC-Switch-v4.0.63-Linux-arm64.deb", using: :nounzip
      sha256 "8a2f7b77cc5d4f0d805cabd8e849152067091493daa21d304b7126441d39fd53"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.63/CC-Switch-v4.0.63-Linux-x86_64.deb", using: :nounzip
      sha256 "c456340c093a58ddd4544d8b449fc82c79267d306bbfff5bbfacd9bbd95aa3b8"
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
