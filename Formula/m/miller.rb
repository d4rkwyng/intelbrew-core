class Miller < Formula
  desc "Like sed, awk, cut, join & sort for name-indexed data such as CSV"
  homepage "https://github.com/johnkerl/miller"
  url "https://github.com/johnkerl/miller/releases/download/v6.23.1/miller-6.23.1.tar.gz"
  sha256 "2c0ff011198f5a5a18bfa5b12d0858116bf1d4c20c3c905a2b829f18d19c0989"
  license "BSD-2-Clause"
  head "https://github.com/johnkerl/miller.git", branch: "main"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/miller-6.23.1"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "dafccffd916ceb8c5dd6cd48e6eb510106b1c1a09ec3c7c29f86c785745d6e77"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "./configure", "--prefix=#{prefix}"
    system "make"
    system "make", "install"
  end

  test do
    (testpath/"test.csv").write <<~CSV
      a,b,c
      1,2,3
      4,5,6
    CSV
    output = pipe_output("#{bin}/mlr --csvlite cut -f a test.csv")
    assert_match "a\n1\n4\n", output
  end
end
