class Gsasl < Formula
  desc "SASL library command-line interface"
  homepage "https://www.gnu.org/software/gsasl/"
  url "https://ftpmirror.gnu.org/gsasl/gsasl-2.2.5.tar.gz"
  mirror "https://ftp.gnu.org/gnu/gsasl/gsasl-2.2.5.tar.gz"
  sha256 "df945124890583b92d7d3b9703f2cfa9a7ee6c48118352a4009b5165f6216dbe"
  license "GPL-3.0-or-later"
  compatibility_version 1

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/gsasl-2.2.5"
    rebuild 1
    sha256 sonoma: "f52564ad7359ae67d39615de6d42b3e6bc32f068324a88c2c1e1baa61491cd73"
  end

  depends_on "libgcrypt"

  on_macos do
    depends_on "gettext"
  end

  deny_network_access!

  def install
    system "./configure", "--with-gssapi-impl=mit", *std_configure_args
    system "make", "install"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gsasl --version")
  end
end
