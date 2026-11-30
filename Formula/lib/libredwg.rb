class Libredwg < Formula
  desc "DWG utilities"
  homepage "https://www.gnu.org/software/libredwg/"
  url "https://ftpmirror.gnu.org/libredwg/libredwg-0.15.tar.gz"
  mirror "https://ftp.gnu.org/gnu/libredwg/libredwg-0.15.tar.gz"
  sha256 "5e6ffef2d680079e25029a88058ca8a1ccae735924ce0bc576331107da740fe6"
  license "GPL-3.0-or-later"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/libredwg-0.15"
    sha256 cellar: :any, sonoma: "d37d19eb20059989384eff7885ca2993eb0975d222c4400ab148d7dc2e10fe5e"
  end

  depends_on "autoconf" => :build
  depends_on "automake" => :build
  depends_on "pkgconf" => :build
  depends_on "texinfo" => :build

  resource "testdata", :test do
    url "https://github.com/LibreDWG/libredwg/raw/refs/heads/master/test/test-data/example_2000.dwg"
    sha256 "34574244d7556d1ef7b437443d9b3d1ad8662e1c669c42d80cff6a8a19799be9"
  end

  deny_network_access!

  def install
    system "./configure", "--disable-silent-rules", *std_configure_args
    system "make"
    system "make", "install"
  end

  test do
    resource("testdata").stage do
      system bin/"dwgread", "-o", "example_2000.dxf", "example_2000.dwg"
      assert_path_exists "example_2000.dxf"
    end
  end
end
