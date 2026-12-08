class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.50.tar.gz"
  sha256 "f30069985c1bab46e8f19c180b35b1054ea0df767a0edc78a1a71e7e91bc446c"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.50/CC-Switch-v4.0.50-Linux-arm64.deb", using: :nounzip
      sha256 "4c530c1ae54e9d958577da736d8f4f4131c920905d001ae2b6e6430a136e8683"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.50/CC-Switch-v4.0.50-Linux-x86_64.deb", using: :nounzip
      sha256 "ffc5c0bfaacb18d1aafbbd5286e48094ab31007d8d65cb8816f1fca088953681"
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
