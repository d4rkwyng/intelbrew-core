class Glow < Formula
  desc "Render markdown on the CLI"
  homepage "https://github.com/charmbracelet/glow"
  url "https://github.com/charmbracelet/glow/archive/refs/tags/v3.1.0.tar.gz"
  sha256 "84e681f919fdbc0d004d4b8bf04bf9ea270de849763f324220264f97ce98e4d6"
  license "MIT"
  compatibility_version 1

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/glow-3.1.0"
    sha256 cellar: :any_skip_relocation, sonoma: "3d3b9413809d540745aa0dbb9226fc7bc23878ed7abe57afedd3fc427a7e01bf"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.Version=#{version}")

    generate_completions_from_executable(bin/"glow", shell_parameter_format: :cobra)
  end

  test do
    test_file = testpath/"test.md"
    test_file.write <<~MARKDOWN
      # header

      **bold**

      ```
      code
      ```
    MARKDOWN

    # failed with Linux CI run, but works with local run
    # https://github.com/charmbracelet/glow/issues/454
    if OS.linux?
      system bin/"glow", test_file
    else
      assert_match "# header", shell_output("#{bin}/glow #{test_file}")
    end
  end
end
