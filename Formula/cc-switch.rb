class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.56.tar.gz"
  sha256 "fb896bf6655aae8dfb0bbfac889586128d575cde33c24b9e862c95964629c92c"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.56/CC-Switch-v4.0.56-Linux-arm64.deb", using: :nounzip
      sha256 "c70370e5de3c09872721926141414a0c96db34364d160239b66766adf59fe09a"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.56/CC-Switch-v4.0.56-Linux-x86_64.deb", using: :nounzip
      sha256 "0d82f0543d08da2794a6e6538d01a81e3c987601fe6bf82565560a0c44aab4ff"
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
