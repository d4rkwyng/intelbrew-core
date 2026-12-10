class Pyrefly < Formula
  desc "Fast type checker and IDE for Python"
  homepage "https://pyrefly.org/"
  url "https://github.com/pyrefly-org/pyrefly/archive/refs/tags/1.5.3.tar.gz"
  sha256 "57687cdca896e12a40bf0044c44b60f7d0b6459f65bb6b979dca7dc41674b2e8"
  license "MIT"
  head "https://github.com/pyrefly-org/pyrefly.git", branch: "main"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/pyrefly-1.5.3"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "0084b2cb6dbce3aa447a12c78015b336127a23542d3e799d6e0ba80ed5997533"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "pyrefly")
  end

  test do
    system bin/"pyrefly", "init"
    (testpath/"test.py").write <<~PYTHON
      def hello(name: str) -> int:
          return f"Hello, {name}!"
    PYTHON

    output = shell_output("#{bin}/pyrefly check #{testpath}/test.py 2>&1", 1)
    assert_match "`str` is not assignable to declared return type `int`", output
  end
end
