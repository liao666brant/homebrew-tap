class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.66.tar.gz"
  sha256 "c0832fb7f70dd274fbf1c76afb9db28adeaa5759e8c747a0f0a75c88292dc134"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.66/CC-Switch-v4.0.66-Linux-arm64.deb", using: :nounzip
      sha256 "66264d6c20a3242a9b1a35de8f60b0982a6cb1e67cabddec0b9982720d7d3fbd"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.66/CC-Switch-v4.0.66-Linux-x86_64.deb", using: :nounzip
      sha256 "8a91123ca768d07a100e8258fc72b8cf323c415c7ac650a840aff77d2a152f9a"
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
