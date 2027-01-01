class Sfcgal < Formula
  desc "C++ wrapper library around CGAL"
  homepage "https://sfcgal.gitlab.io/SFCGAL/"
  url "https://gitlab.com/sfcgal/SFCGAL/-/archive/v2.3.1/SFCGAL-v2.3.1.tar.gz"
  sha256 "b71cff531cf3a500e56e90d7102cb6c60c940952d7de9a5fbd6b813d16584389"
  license "LGPL-2.0-or-later"
  revision 1
  compatibility_version 1

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/sfcgal-2.3.1_1"
    sha256 cellar: :any, sonoma: "3a41f330ad28f23bfff05d2c0ede8a6029f74f53384f5a3f363b3918ecf0eadd"
  end

  depends_on "cmake" => :build
  depends_on "eigen" => :build
  depends_on "nlohmann-json" => :build
  depends_on "boost"
  depends_on "cgal"
  depends_on "gmp"
  depends_on "mpfr"

  deny_network_access!

  def install
    # TODO: Drop SFCGAL_WITH_EIGEN=ON once SFCGAL enbles it when Eigen is detected
    # See: https://gitlab.com/sfcgal/SFCGAL/-/merge_requests/778
    system "cmake", "-S", ".", "-B", "build", "-DSFCGAL_WITH_EIGEN=ON", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_equal prefix.to_s, shell_output("#{bin}/sfcgal-config --prefix").strip
  end
end
