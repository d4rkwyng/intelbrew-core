class AutoconfArchive < Formula
  desc "Collection of over 500 reusable autoconf macros"
  homepage "https://savannah.gnu.org/projects/autoconf-archive/"
  url "https://ftpmirror.gnu.org/autoconf-archive/autoconf-archive-2026.11.11.tar.xz"
  mirror "https://ftp.gnu.org/gnu/autoconf-archive/autoconf-archive-2026.11.11.tar.xz"
  sha256 "2c18f15e2b3bb79e09622b27391df07d8608ce9f07fbfc7c1143fa683891ab26"
  license "GPL-3.0-or-later"
  compatibility_version 1

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/autoconf-archive-2026.11.11"
    rebuild 2
    sha256 cellar: :any_skip_relocation, sonoma: "e97d71f44779df6d3657e6ecda7c4d76b54ffc45601fbaa0c2a80062882f0754"
  end

  depends_on "texinfo" => :build
  # autoconf-archive is useless without autoconf
  depends_on "autoconf"

  deny_network_access!

  def install
    # Build `:all` bottle
    contain_homebrew_prefix = %w[ChangeLog doc/ax_boost_base.texi doc/autoconf-archive.info-1 m4/ax_boost_base.m4]
    inreplace contain_homebrew_prefix, "/opt/homebrew", HOMEBREW_PREFIX

    system "./configure", *std_configure_args
    system "make", "install"
  end

  test do
    (testpath/"configure.ac").write <<~M4
      AC_INIT([test], [0.1])
      AX_CHECK_ENABLE_DEBUG
      AC_OUTPUT
    M4

    system formula_opt_bin("autoconf")/"autoconf", "configure.ac"
    assert_path_exists testpath/"autom4te.cache"
  end
end
