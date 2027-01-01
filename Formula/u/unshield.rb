class Unshield < Formula
  desc "Extract files from InstallShield cabinet files"
  homepage "https://github.com/twogood/unshield"
  url "https://github.com/twogood/unshield/archive/refs/tags/1.8.0.tar.gz"
  sha256 "09de2a5ce990ea3df2f654e40c01420d043a5fab1c41abda0098d238b244c22b"
  license "MIT"
  head "https://github.com/twogood/unshield.git", branch: "main"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/unshield-1.8.0"
    rebuild 1
    sha256 cellar: :any, sonoma: "9aeffcfaa5c2c68cc3fd747b67c19483b7aa8ce1f302c06a26befb092a83632d"
  end

  depends_on "cmake" => :build
  depends_on "openssl@4"

  on_linux do
    depends_on "zlib-ng-compat"
  end

  deny_network_access!

  def install
    # cmake check for libiconv will miss the OS library without this hint
    ENV.append "LDFLAGS", "-liconv" if OS.mac?

    system "cmake", "-S", ".", "-B", "build", "-DUSE_OUR_OWN_MD5=OFF", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    system bin/"unshield", "-e", "sjis", "-V"
  end
end
