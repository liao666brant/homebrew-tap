class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.47.tar.gz"
  sha256 "1a4237eaee16ea5a3c951241f34554892951de8c6fa598626d92f417bf211666"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.47/CC-Switch-v4.0.47-Linux-arm64.deb", using: :nounzip
      sha256 "28981dbfc49a52e2f107c579b8f76f449c2302e65307077154a29b329d4ea411"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.47/CC-Switch-v4.0.47-Linux-x86_64.deb", using: :nounzip
      sha256 "b935ea9abe03e789a6a888c16db71437d1266cfe8189c0c8372e68a9f010dd85"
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
