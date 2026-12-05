class Shellcheck < Formula
  desc "Static analysis and lint tool, for (ba)sh scripts"
  homepage "https://www.shellcheck.net/"
  url "https://github.com/koalaman/shellcheck/archive/refs/tags/v0.12.0.tar.gz"
  sha256 "613e86f171ea29e9078e0503c7a97e0059fec6f9d77f10e314d7c7aea81dac2a"
  license "GPL-3.0-or-later"
  compatibility_version 1
  head "https://github.com/koalaman/shellcheck.git", branch: "master"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/shellcheck-0.12.0"
    sha256 cellar: :any, sonoma: "6f11284946b75748cd6e0957b12df58fd9b4c65eca8fa386ad9f3d0e354a3f81"
  end

  depends_on "cabal-install" => [:build, :no_linkage]
  depends_on "ghc" => [:build, :no_linkage]
  depends_on "pandoc" => [:build, :no_linkage]
  depends_on "gmp"

  uses_from_macos "libffi"

  deny_network_access!

  def fetch
    system "cabal", "v2-update"
    system "cabal", "v2-install", "--only-download", *std_cabal_v2_args
  end

  def install
    system "cabal", "v2-install", *std_cabal_v2_args
    system "./manpage"
    man1.install "shellcheck.1"
  end

  test do
    sh = testpath/"test.sh"
    sh.write <<~SH
      for f in $(ls *.wav)
      do
        echo "$f"
      done
    SH
    assert_match "[SC2045]", shell_output("#{bin}/shellcheck -f gcc #{sh}", 1)
  end
end
