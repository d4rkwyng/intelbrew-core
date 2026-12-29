class Rustscan < Formula
  desc "Modern Day Portscanner"
  homepage "https://github.com/bee-san/RustScan"
  url "https://github.com/bee-san/RustScan/archive/refs/tags/4.0.1.tar.gz"
  sha256 "cee8128152cbed0c342c1f8da650e6059d13499329e66031769a30a6be1215f6"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/rustscan-4.0.1"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "a2a3b8cc8995fdf4b3fda1d62e9c5f8d3df7222dbcf7826bcfd3ef286b2ee694"
  end

  depends_on "rust" => :build
  depends_on "nmap"

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    refute_match("panic", shell_output("#{bin}/rustscan --greppable -a 127.0.0.1"))
    refute_match("panic", shell_output("#{bin}/rustscan --greppable -a 0.0.0.0"))
  end
end
