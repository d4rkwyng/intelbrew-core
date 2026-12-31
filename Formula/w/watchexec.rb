class Watchexec < Formula
  desc "Execute commands when watched files change"
  homepage "https://watchexec.github.io/"
  url "https://github.com/watchexec/watchexec/archive/refs/tags/v2.10.0.tar.gz"
  sha256 "ec634f5d8958e6fbe7010c8ff132a61373840f516bdcf742176cd81577218c51"
  license "Apache-2.0"
  head "https://github.com/watchexec/watchexec.git", branch: "main"

  # The repository has stray tags from the merged `notify` history (e.g. `v4.0.1`),
  # so check GitHub releases instead of Git tags.
  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/watchexec-2.10.0"
    sha256 cellar: :any_skip_relocation, sonoma: "782c51544318dde0fe7beeee2e6ce77c7d46ba44dbd6d98bdc93581aca11b73d"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/cli")

    generate_completions_from_executable(bin/"watchexec", shell_parameter_format: "--completions=")
    man1.install "doc/watchexec.1"
  end

  test do
    o = IO.popen("#{bin}/watchexec -1 --postpone -- echo 'saw file change'")
    sleep 15
    touch "test"
    sleep 15
    Process.kill("TERM", o.pid)
    assert_match "saw file change", o.read

    assert_match version.to_s, shell_output("#{bin}/watchexec --version")
  end
end
