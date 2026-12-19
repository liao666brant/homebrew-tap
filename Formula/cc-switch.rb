class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.58.tar.gz"
  sha256 "fad0ad9b12a2b58f37380667f96821572a6677917e21bc815b5142060991047d"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.58/CC-Switch-v4.0.58-Linux-arm64.deb", using: :nounzip
      sha256 "1e89eafd7f7329f7eca3e24b52926d892cfc29cb348a558950b47869f46621cb"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.58/CC-Switch-v4.0.58-Linux-x86_64.deb", using: :nounzip
      sha256 "c3c4f8ef28a555650ac6c2d8992765c4d5e2f985f5db8a38952afd563e135864"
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
