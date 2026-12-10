class Hadolint < Formula
  desc "Smarter Dockerfile linter to validate best practices"
  homepage "https://github.com/hadolint/hadolint"
  url "https://hackage.haskell.org/package/hadolint-2.16.1/hadolint-2.16.1.tar.gz"
  sha256 "a42f0887d8a739fd9ac9cb78955a05f90eb6552dd5593adaed4dde1d41a8e2af"
  license "GPL-3.0-only"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/hadolint-2.16.1"
    sha256 cellar: :any, sonoma: "a26115359ff6a24f6c3df5df4235a3d74c6c27659a2307102de6e04a9d394ecd"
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
