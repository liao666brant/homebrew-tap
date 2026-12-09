class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.51.tar.gz"
  sha256 "53d4fef7e2f1acb7d579c6a73599bdc2ec6c194c96faab02f0704314078833a1"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.51/CC-Switch-v4.0.51-Linux-arm64.deb", using: :nounzip
      sha256 "6fcb7647a1a899fae83e375d22ba9f2fdd09d8cb5a8ba8793d6809ce62539458"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.51/CC-Switch-v4.0.51-Linux-x86_64.deb", using: :nounzip
      sha256 "a079d1b9b15d8b151e71480b552c4501fa4f0e858f74d7097728f8a16c8f0b4c"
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
