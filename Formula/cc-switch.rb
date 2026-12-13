class CcSwitch < Formula
  desc "All-in-one desktop assistant for AI coding tools"
  homepage "https://github.com/farion1231/cc-switch"
  url "https://github.com/farion1231/cc-switch/archive/refs/tags/v4.0.53.tar.gz"
  sha256 "b53196773e3a6ef7807f6bfba28d234e6f20659b51f5216db1fef919445a1b5b"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :linux

  resource "binary" do
    on_arm do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.53/CC-Switch-v4.0.53-Linux-arm64.deb", using: :nounzip
      sha256 "f5a9d9253e77424c674b7c97fcbbee25e49393abfda2d954fd1186048339c128"
    end

    on_intel do
      url "https://github.com/farion1231/cc-switch/releases/download/v4.0.53/CC-Switch-v4.0.53-Linux-x86_64.deb", using: :nounzip
      sha256 "44c00d2de6f792dc236a6787ee6f860f797f2c2b39fcc14b9520dff939b6ce02"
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
