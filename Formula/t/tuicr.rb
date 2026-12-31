class Tuicr < Formula
  desc "Code review TUI with vim keybindings"
  homepage "https://tuicr.dev/"
  url "https://github.com/agavra/tuicr/archive/refs/tags/v0.31.0.tar.gz"
  sha256 "5f0e9873d950d749ef6e5ac01a64736f81642d1fbd36a2c4d40941885a5621e0"
  license "MIT"
  revision 1
  head "https://github.com/agavra/tuicr.git", branch: "main"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/tuicr-0.31.0_1"
    sha256 cellar: :any, sonoma: "ed28f7eeda1dc98697177e16766c4828e37ad1907ce946706d2d97c7cf8fc065"
  end

  depends_on "pkgconf" => :build
  depends_on "rust" => :build
  depends_on "libgit2"

  # Support libgit2 2.0
  patch do
    url "https://github.com/agavra/tuicr/commit/80dab2f9c296bd56db2ce38a537f31f9662adda8.patch?full_index=1"
    sha256 "77c0dbc8fe8fb78a15ceb6ef475d55811cf48d7a44ef25fc55c80514527c3830"
    type :unofficial
    resolves "https://github.com/agavra/tuicr/pull/1121"
  end

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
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
  end
end
