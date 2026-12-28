class Hadolint < Formula
  desc "Smarter Dockerfile linter to validate best practices"
  homepage "https://github.com/hadolint/hadolint"
  url "https://hackage.haskell.org/package/hadolint-2.18.0/hadolint-2.18.0.tar.gz"
  sha256 "a2af02a2233897ff637048a2ce95e34b22acd48951c6ed0aed3acf5ea3de544d"
  license "GPL-3.0-only"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/hadolint-2.18.0"
    sha256 cellar: :any, sonoma: "f4ff006911388d21a0fb671f3afd782fffde46330654b6e6f1402f83cf999f3b"
  end

  depends_on "cabal-install" => :build
  depends_on "ghc" => :build
  depends_on "gmp"

  uses_from_macos "libffi"
  uses_from_macos "xz"

  on_linux do
    depends_on "zlib-ng-compat"
  end

  deny_network_access!

  def fetch
    # Workaround for GHC 9.14 until hadolint allows parallel >= 3.3
    system "cabal", "v2-configure", "--allow-newer=base,time"

    system "cabal", "v2-update"
    system "cabal", "v2-install", "--only-download", *std_cabal_v2_args
  end

  def install
    system "cabal", "v2-install", *std_cabal_v2_args
  end

  test do
    df = testpath/"Dockerfile"
    df.write <<~DOCKERFILE
      FROM debian
    DOCKERFILE
    assert_match "DL3006", shell_output("#{bin}/hadolint #{df}", 1)
  end
end
