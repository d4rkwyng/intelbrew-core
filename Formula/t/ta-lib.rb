class TaLib < Formula
  desc "Tools for market analysis"
  homepage "https://ta-lib.org/"
  url "https://github.com/ta-lib/ta-lib/releases/download/v0.8.4/ta-lib-0.8.4-src.tar.gz"
  sha256 "e8f8f5a61e6b0981d2314485d5151660735828ba461fbd7ebced1d1312edcae3"
  license "BSD-3-Clause"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/ta-lib-0.8.4"
    rebuild 1
    sha256 cellar: :any, sonoma: "7f3981b9cc646b9f7ff9e08e066d955f6eb9f85fb0f77eb142694300b93cecae"
  end

  on_macos do
    depends_on "autoconf" => :build
    depends_on "automake" => :build
    depends_on "libtool" => :build
  end

  deny_network_access!

  def install
    ENV.deparallelize
    # Call autoreconf on macOS to fix -flat_namespace usage
    system "autoreconf", "--force", "--install", "--verbose" if OS.mac?
    system "./configure", *std_configure_args
    system "make", "install"
    bin.install "src/tools/ta_regtest/.libs/ta_regtest"
  end

  test do
    system bin/"ta_regtest"
  end
end
