class Jpegoptim < Formula
  desc "Utility to optimize JPEG files"
  homepage "https://github.com/tjko/jpegoptim"
  url "https://github.com/tjko/jpegoptim/releases/download/v1.5.7/jpegoptim-1.5.7.zip"
  sha256 "f64fabd10137999fb57478c71dd315b589fef1b4f2e4c42eefab81ddf464a826"
  license "GPL-3.0-or-later"
  head "https://github.com/tjko/jpegoptim.git", branch: "main"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/jpegoptim-1.5.7"
    rebuild 1
    sha256 cellar: :any, sonoma: "aa070ea4808b55d84c284e7415839d49da9bb25b9ea0b49efa491c7435c9a7cb"
  end

  depends_on "jpeg-turbo"

  deny_network_access!

  def install
    system "./configure", *std_configure_args
    ENV.deparallelize # Install is not parallel-safe
    system "make", "install"
  end

  test do
    source = test_fixtures("test.jpg")
    assert_match "OK", shell_output("#{bin}/jpegoptim --noaction #{source}")
  end
end
