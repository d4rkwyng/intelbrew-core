class Micropython < Formula
  desc "Python implementation for microcontrollers and constrained systems"
  homepage "https://www.micropython.org/"
  url "https://github.com/micropython/micropython/releases/download/v1.30.0/micropython-1.30.0.tar.xz"
  sha256 "5f84c305971effb112b0588818d3d99bcbbce3f20179ba85f481e50672ae8ff4"
  license "MIT"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/micropython-1.30.0"
    sha256 cellar: :any_skip_relocation, sonoma: "9289e521e11eeca01c8602333bbdbb58a705e253d8e3247cc68ed6dcb31de6e4"
  end

  depends_on "pkgconf" => :build
  uses_from_macos "libffi"
  uses_from_macos "python" # Requires libffi v3 closure API

  deny_network_access!

  def install
    system "make", "-C", "ports/unix", "install", "PREFIX=#{prefix}"
    bin.install "mpy-cross/build/mpy-cross"
  end

  test do
    lib_version = "6" if OS.linux?

    # Test the FFI module
    (testpath/"ffi-hello.py").write <<~PYTHON
      import ffi

      libc = ffi.open("#{shared_library("libc", lib_version)}")
      printf = libc.func("v", "printf", "s")
      printf("Hello!\\n")
    PYTHON

    system bin/"mpy-cross", "ffi-hello.py"
    system bin/"micropython", "ffi-hello.py"
  end
end
