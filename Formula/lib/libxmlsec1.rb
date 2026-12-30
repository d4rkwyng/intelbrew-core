class Libxmlsec1 < Formula
  desc "XML security library"
  homepage "https://www.aleksey.com/xmlsec/"
  url "https://github.com/lsh123/xmlsec/releases/download/1.3.14/xmlsec1-1.3.14.tar.gz"
  mirror "https://www.aleksey.com/xmlsec/download/xmlsec1-1.3.14.tar.gz"
  sha256 "ba4c9c1271ba746582a5b823bdaca31d423a4200489fc452acfd52f3d5073612"
  license "MIT"
  compatibility_version 6

  # Checking the first-party download page persistently fails in the autobump
  # environment, so we check GitHub releases as a workaround.
  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/libxmlsec1-1.3.14"
    sha256 cellar: :any, sonoma: "40d52837a38d598d3eb97a60affaae3d56de6d1e126c1aebba5d59f4ff5dea0b"
  end

  depends_on "pkgconf" => :build
  depends_on "gnutls" # Yes, it wants both ssl/tls variations
  depends_on "libxml2"
  depends_on "openssl@4"

  uses_from_macos "libxslt"

  deny_network_access!

  def install
    openssl_prefix = dep("openssl").opt_prefix
    # `lasso` needs DES
    args = %W[
      --disable-apps-crypto-dl
      --disable-crypto-dl
      --disable-mscrypto
      --disable-mscng
      --enable-des
      --without-nss
      --without-nspr
      --with-openssl=#{openssl_prefix}
    ]

    system "./configure", *args, *std_configure_args
    system "make", "install"
  end

  test do
    system bin/"xmlsec1", "--version"
    system bin/"xmlsec1-config", "--version"
  end
end
