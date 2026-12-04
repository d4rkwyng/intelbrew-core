class Stylua < Formula
  desc "Opinionated Lua code formatter"
  homepage "https://github.com/JohnnyMorganz/StyLua"
  url "https://github.com/JohnnyMorganz/StyLua/archive/refs/tags/v2.6.0.tar.gz"
  sha256 "d58083b5d453df38b5c78c6839e80b256b434eb7d4aca3f529a1972b6c9115ac"
  license "MPL-2.0"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/stylua-2.6.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "4aa24af124a3bd732c9db74f8d645822e3d9727b0fb5b46ace7b9c92c3718246"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", "--all-features", *std_cargo_args
  end

  test do
    (testpath/"test.lua").write("local  foo  = {'bar'}")
    system bin/"stylua", "test.lua"
    assert_equal "local foo = { \"bar\" }\n", (testpath/"test.lua").read
  end
end
