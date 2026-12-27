class WasmPack < Formula
  desc "Your favorite rust -> wasm workflow tool!"
  homepage "https://wasm-bindgen.github.io/wasm-pack/"
  url "https://github.com/wasm-bindgen/wasm-pack/archive/refs/tags/v0.15.2.tar.gz"
  sha256 "2ed51291287a3a437855cc0932b2139e3680ff5838ff0b01e0bc7a793600223b"
  license any_of: ["Apache-2.0", "MIT"]
  compatibility_version 1
  head "https://github.com/wasm-bindgen/wasm-pack.git", branch: "master"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/wasm-pack-0.15.2"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "6ac1c96a6aec70b73939506623f2de74728c8aa76d731d08c99e83c730ae58f7"
  end

  depends_on "cmake" => :build
  depends_on "rust" => :build
  depends_on "rustup" => :test

  allow_network_access! :test

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "wasm-pack #{version}", shell_output("#{bin}/wasm-pack --version")

    ENV.prepend_path "PATH", formula_opt_bin("rustup")
    system "rustup", "set", "profile", "minimal"
    system "rustup", "default", "stable"

    # Prevent Homebrew/CI AArch64 CPU features from bleeding into wasm32 builds
    ENV.delete "RUSTFLAGS"
    ENV.delete "CARGO_ENCODED_RUSTFLAGS"

    # Explicitly enable reference-types to resolve "failed to find intrinsics" error
    ENV.append_to_rustflags "-C target-feature=+reference-types"

    system bin/"wasm-pack", "new", "hello-wasm"
    system bin/"wasm-pack", "build", "hello-wasm"
    assert_path_exists testpath/"hello-wasm/pkg/hello_wasm_bg.wasm"
  end
end
