class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.57.tar.gz"
  sha256 "9a7d91eab9b35fb4a8ebe54335384378af2c9158052d639ceeed61db81aac0c8"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.57/CC-Switch-v4.0.57-Linux-arm64.deb", using: :nounzip
      sha256 "64b26e7fd0566d939c64f67e5a092d12ed21e4998f698f3ff1630e7d6146061e"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.57/CC-Switch-v4.0.57-Linux-x86_64.deb", using: :nounzip
      sha256 "16b6ba884b8883addafee6cc60933f6d7fbc202b096c3ba26d3fa22253cd7638"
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
