class Delve < Formula
  desc "Debugger for the Go programming language"
  homepage "https://github.com/go-delve/delve"
  url "https://github.com/go-delve/delve/archive/refs/tags/v1.28.0.tar.gz"
  sha256 "44cb6f1a7a4163b1f7782eeaa8ad98747c8d3067cd4ee97fb6128ee1c227dcda"
  license "MIT"
  head "https://github.com/go-delve/delve.git", branch: "master"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/delve-1.28.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "438635517cd0242d686d8f5c850dd3c0358930c0702fff22c95dec6c732883ba"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args(output: bin/"dlv"), "./cmd/dlv"

    generate_completions_from_executable(bin/"dlv", shell_parameter_format: :cobra)
  end

  test do
    assert_match(/^Version: #{version}$/, shell_output("#{bin}/dlv version"))
  end
end
