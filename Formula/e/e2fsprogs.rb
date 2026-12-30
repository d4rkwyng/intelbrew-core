class E2fsprogs < Formula
  desc "Utilities for the ext2, ext3, and ext4 file systems"
  homepage "https://e2fsprogs.sourceforge.net/"
  url "https://downloads.sourceforge.net/project/e2fsprogs/e2fsprogs/v1.47.4/e2fsprogs-1.47.4.tar.gz"
  sha256 "2cec05f39c20ee621f14926195664e66e6017190ac8e4bbdb16d86082e43c5da"
  license all_of: [
    "GPL-2.0-or-later",
    "LGPL-2.0-or-later", # lib/ex2fs
    "LGPL-2.0-only",     # lib/e2p
    "MIT",               # lib/et, lib/ss
  ]
  compatibility_version 1
  head "https://git.kernel.org/pub/scm/fs/ext2/e2fsprogs.git", branch: "master"

  livecheck do
    url :stable
    regex(%r{url=.*?/e2fsprogs[._-]v?(\d+(?:\.\d+)+)\.t}i)
  end

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/e2fsprogs-1.47.4"
    rebuild 2
    sha256 sonoma: "717200e46112d44dfb5af121c38dc907c45f42e6a273bd953d95a667840605bc"
  end

  keg_only :shadowed_by_macos

  depends_on "pkgconf" => :build
  depends_on "libblkid"
  depends_on "libuuid"

  on_macos do
    depends_on "gettext"
  end

  on_linux do
    keg_only "it conflicts with the bundled copy in `krb5`"
  end

  deny_network_access!

  def install
    rm_r(["lib/blkid", "lib/uuid"])

    args = %W[
      --sysconfdir=#{etc}
      --disable-e2initrd-helper
      --disable-libblkid
      --disable-libuuid
    ]
    args += if OS.linux?
      %w[
        --enable-elf-shlibs
        --disable-fsck
        --disable-uuidd
        --without-crond-dir
      ]
    else
      ["--enable-bsd-shlibs"]
    end

    system "./configure", *args, *std_configure_args
    system "make"

    # Fix: lib/libcom_err.1.1.dylib: No such file or directory
    ENV.deparallelize

    system "make", "install"
    system "make", "install-libs"
  end

  test do
    system bin/"lsattr", "-al"
  end
end
