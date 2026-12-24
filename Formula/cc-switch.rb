class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.61.tar.gz"
  sha256 "32994835567319fd37931f96b39c858144dc54efa75d46ba869b8f92a442c56f"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.61/CC-Switch-v4.0.61-Linux-arm64.deb", using: :nounzip
      sha256 "52b9a2d942b98b20da19aca9e14023e643db304073193594321e8741a36035a4"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.61/CC-Switch-v4.0.61-Linux-x86_64.deb", using: :nounzip
      sha256 "df4fa0d4cb0c84062d53a898f793acd658a34fb985950c36c3653ed188104978"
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
