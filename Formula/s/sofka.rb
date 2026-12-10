class Sofka < Formula
  desc "Kubernetes TUI, reimagined in Rust"
  homepage "https://github.com/nklmilojevic/sofka"
  url "https://github.com/nklmilojevic/sofka/archive/refs/tags/v0.44.1.tar.gz"
  sha256 "a7b642cb3f0220d18beee002346216e1115c0459549f3856b28698b0f034b979"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/sofka-0.44.1"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "2f62937c75fbe83b444f79708367d150a65cd430286a1d62d7b51df01bbbd5dc"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
    generate_completions_from_executable(bin/"sofka", "completion")
  end

  test do
    assert_equal "sofka #{version}\n", shell_output("#{bin}/sofka --version")
    assert_match "failed to read kubeconfig", shell_output("#{bin}/sofka --check 2>&1", 1)
  end
end
