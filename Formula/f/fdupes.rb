class Fdupes < Formula
  desc "Identify or delete duplicate files"
  homepage "https://github.com/adrianlopezroche/fdupes"
  url "https://github.com/adrianlopezroche/fdupes/releases/download/v2.5.2/fdupes-2.5.2.tar.gz"
  sha256 "6348b11315381125360a8b9d212926de696142066bd1ddd3fd88cd080d13a18f"
  license "MIT"
  version_scheme 1

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/fdupes-2.5.2"
    rebuild 1
    sha256 cellar: :any, sonoma: "7d823a1c2d3ebb59c6e8c292dd438f016ec065d9cd47fb6903971d14ec457a56"
  end

  depends_on "pcre2"

  uses_from_macos "ncurses"
  uses_from_macos "sqlite"

  deny_network_access!

  def install
    system "./configure", *std_configure_args.reject { |s| s["--disable-debug"] }
    system "make"
    system "make", "install"
  end

  test do
    touch "a"
    touch "b"

    dupes = shell_output("#{bin}/fdupes .").strip.split("\n").sort
    assert_equal ["./a", "./b"], dupes
  end
end
