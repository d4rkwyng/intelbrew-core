class Simdutf < Formula
  desc "Unicode conversion routines, fast"
  homepage "https://simdutf.github.io/simdutf/"
  url "https://github.com/simdutf/simdutf/archive/refs/tags/v9.6.0.tar.gz"
  sha256 "ed3d1a58a617bd377ee146bc55aed914cd87c6cecfffa2304ba34717199ca276"
  license any_of: ["Apache-2.0", "MIT"]
  compatibility_version 10
  head "https://github.com/simdutf/simdutf.git", branch: "master"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/simdutf-9.6.0"
    rebuild 1
    sha256 cellar: :any, sonoma: "2a3667a72815733ea3c9405b2fe90543ae19846c68f6979430a307f861aa72bb"
  end

  depends_on "aklomp-base64" => :build
  depends_on "cmake" => :build
  depends_on "icu4c@79"

  uses_from_macos "python" => :build

  on_macos do
    # Intelbrew: simdutf only builds atomic_* with std::atomic_ref (libc++ 19+, Apple clang 17+).
    depends_on "llvm" => :build if DevelopmentTools.clang_build_version <= 1699
  end

  # Intelbrew: build with brew llvm on Apple clang 16; see the llvm build dep above.
  fails_with :clang do
    build 1699
    cause "simdutf's atomic_* functions need std::atomic_ref (__cpp_lib_atomic_ref, libc++ 19+)"
  end

  deny_network_access!

  def install
    # C++20 is needed by `node`
    args = %W[
      -DBUILD_SHARED_LIBS=ON
      -DCMAKE_INSTALL_RPATH=#{rpath}
      -DCMAKE_BUILD_WITH_INSTALL_RPATH=ON
      -DCPM_LOCAL_PACKAGES_ONLY=ON
      -DPython3_EXECUTABLE=#{which("python3")}
      -DSIMDUTF_BENCHMARKS=ON
      -DSIMDUTF_CXX_STANDARD=20
    ]
    system "cmake", "-S", ".", "-B", "build", *args, *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
    bin.install "build/benchmarks/benchmark" => "sutf-benchmark"
  end

  test do
    system bin/"sutf-benchmark", "--random-utf8", "10240", "-I", "100"
  end
end
