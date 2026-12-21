class Gsl < Formula
  desc "Numerical library for C and C++"
  homepage "https://www.gnu.org/software/gsl/"
  url "https://ftpmirror.gnu.org/gsl/gsl-2.9.tar.gz"
  mirror "https://ftp.gnu.org/gnu/gsl/gsl-2.9.tar.gz"
  sha256 "9af74cd9f2dde82f36eb9bab12b6c56e408f2f635f56e0b117cb29ba6dd1b31e"
  license "GPL-3.0-or-later"
  compatibility_version 1

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/gsl-2.9"
    rebuild 1
    sha256 cellar: :any, sonoma: "83f8f6ab2a1ec9df3e55e78b3160d12fae49cbc2cc9cf5b3147fefe2d18053b0"
  end

  deny_network_access!

  def install
    system "./configure", *std_configure_args.reject { |s| s["--disable-debug"] }
    system "make"
    system "make", "install"
  end

  test do
    system bin/"gsl-randist", "0", "20", "cauchy", "30"
  end
end
