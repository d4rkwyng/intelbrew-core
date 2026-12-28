class MermanCli < Formula
  desc "Mermaid.js, but headless, in Rust"
  homepage "https://frankorz.com/merman/"
  url "https://github.com/Latias94/merman/archive/refs/tags/v0.14.0.tar.gz"
  sha256 "1d43ae2ad618f62df618a89744676dd72164d8cb68af6948de44b04ec90cf13d"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/merman-cli-0.14.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "b4615033bd93e1a73c90007df37f05146d820c9c45c804dab7805c4bba6ea979"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/merman-cli", features: %w[math network-icons])

    generate_completions_from_executable(bin/"merman-cli", "completion", shells: [:bash, :zsh, :fish, :pwsh])
    man1.install Dir["crates/merman-cli/assets/man/*.1"]
  end

  test do
    mermaid = <<~MMD
      flowchart TD
        A[Start] --> B{Decision}
        B -->|Yes| C[Do thing]
        B -->|No| D[Do other thing]
    MMD
    testdata = testpath/"sample.mmd"
    testdata.write(mermaid)
    assert_match "svg", shell_output("#{bin}/merman-cli render --format svg --output - #{testdata}")
  end
end
