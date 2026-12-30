class Hadolint < Formula
  desc "Smarter Dockerfile linter to validate best practices"
  homepage "https://github.com/hadolint/hadolint"
  url "https://hackage.haskell.org/package/hadolint-2.19.0/hadolint-2.19.0.tar.gz"
  sha256 "5853cf91382fe9f9e4cd247fed33843094384458eab92a678bf0f2f839252273"
  license "GPL-3.0-only"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/hadolint-2.19.0"
    sha256 cellar: :any, sonoma: "87229942b18a147bd600d147f0c54cb23c60878df8325789efd1e7e350b0e8f0"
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
