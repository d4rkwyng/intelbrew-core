class W3m < Formula
  desc "Pager/text based browser"
  homepage "https://w3m.sourceforge.net/"
  url "https://git.sr.ht/~rkta/w3m/archive/v0.5.6.tar.gz"
  sha256 "8dd652cd3f31817d68c7263c34eeffb50118c80be19e1159bf8cbf763037095e"
  license "w3m"
  revision 1
  compatibility_version 1
  head "https://git.sr.ht/~rkta/w3m", branch: "master"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/w3m-0.5.6_1"
    rebuild 1
    sha256 sonoma: "6051a91ff5f1eed1425b9580b01a688d7ef239c81eeb12c96199f7f0af977a98"
  end

  depends_on "gettext" => :build
  depends_on "pkgconf" => :build
  depends_on "bdw-gc"
  depends_on "openssl@4"

  uses_from_macos "ncurses"

  on_macos do
    depends_on "gettext"
  end

  on_linux do
    depends_on "zlib-ng-compat"
  end

  allow_network_access! :test

  def install
    openssl_prefix = dep("openssl").opt_prefix
    system "./configure", "--disable-image",
                          "--with-ssl=#{openssl_prefix}",
                          *std_configure_args
    system "make", "install"
  end

  test do
    assert_match "DuckDuckGo", shell_output("#{bin}/w3m -dump https://duckduckgo.com")
  end
end
