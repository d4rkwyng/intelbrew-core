class Hadolint < Formula
  desc "Smarter Dockerfile linter to validate best practices"
  homepage "https://github.com/hadolint/hadolint"
  url "https://hackage.haskell.org/package/hadolint-2.20.0/hadolint-2.20.0.tar.gz"
  sha256 "1e1fba01bc7825a167ad57f9fea7701811f5a532c1e47d693d9e70d1aa8984bd"
  license "GPL-3.0-only"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/hadolint-2.20.0"
    sha256 cellar: :any, sonoma: "7ffcf1cdc0366334b0ea8610912665d61050cd13f5e886f9919ee76fde1e2c73"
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
