class Tuicr < Formula
  desc "Code review TUI with vim keybindings"
  homepage "https://tuicr.dev/"
  url "https://github.com/agavra/tuicr/archive/refs/tags/v0.32.0.tar.gz"
  sha256 "d8ba51948683638128f2b41cf68ae6706d271a8a6def574bb183218356ae44f8"
  license "MIT"
  head "https://github.com/agavra/tuicr.git", branch: "main"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/tuicr-0.32.0"
    sha256 cellar: :any, sonoma: "9fa7e5c5daef5a4ad3f73e2efe81cf827d9d1be8483ab2f3a1b6a38c543d310b"
  end

  depends_on "pkgconf" => :build
  depends_on "rust" => :build
  depends_on "libgit2@1.9" # TODO: migrate to `libgit2`, https://github.com/agavra/tuicr/pull/1121

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    ENV["LIBGIT2_NO_VENDOR"] = "1"

    system "cargo", "install", *std_cargo_args
  end

  test do
    system "git", "init"
    system "git", "config", "user.name", "test"
    system "git", "config", "user.email", "test@example.com"
    (testpath/"test.txt").write("hello world\n")
    system "git", "add", "test.txt"
    system "git", "commit", "-m", "Initial commit"

    assert_equal "[]\n", shell_output("#{bin}/tuicr review list --all")

    require "utils/linkage"

    libraries = [
      dep("libgit2").opt_lib/shared_library("libgit2"),
    ]

    libraries.each do |library|
      assert Utils.binary_linked_to_library?(bin/"tuicr", library),
             "No linkage with #{library.basename}! Cargo is likely using a vendored version."
    end
  end
end
