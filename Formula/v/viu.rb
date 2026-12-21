class Viu < Formula
  desc "Simple terminal image viewer written in Rust"
  homepage "https://github.com/atanunq/viu"
  url "https://github.com/atanunq/viu/archive/refs/tags/v1.8.0.tar.gz"
  sha256 "4edb8a699533eee0bb2f17ee96d276c43d144ec5b5a3a16c726acaa31d828886"
  license "MIT"
  head "https://github.com/atanunq/viu.git", branch: "master"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/viu-1.8.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "54efed7aa5c6642a650ef15f9fe7c01092dcafbc70d91f96ce169982d6b4bc9c"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    expected_output = "\e[0m\e[38;5;202m▀\e[0m"
    output = shell_output("#{bin}/viu --blocks #{test_fixtures("test.jpg")}").chomp
    assert_equal expected_output, output
  end
end
