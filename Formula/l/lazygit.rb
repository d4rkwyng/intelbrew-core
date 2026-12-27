class Lazygit < Formula
  desc "Simple terminal UI for git commands"
  homepage "https://github.com/jesseduffield/lazygit/"
  url "https://github.com/jesseduffield/lazygit/archive/refs/tags/v0.69.0.tar.gz"
  sha256 "d937c3029bdfd26f2d9612ea978c29d035393f7b43298bdbdf136b92f4ab24c0"
  license "MIT"
  head "https://github.com/jesseduffield/lazygit.git", branch: "master"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/lazygit-0.69.0"
    sha256 cellar: :any_skip_relocation, sonoma: "5137036c4a5e19338931b7e8826b10f6e5dd8756c35fec57d10177d4241fdf81"
  end

  depends_on "go" => :build

  deny_network_access!

  def install
    ENV["CGO_ENABLED"] = OS.mac? ? "1" : "0"
    ldflags = "-X main.version=#{version} -X main.buildSource=#{tap.user}"
    system "go", "build", "-mod=vendor", *std_go_args(ldflags:)

    generate_completions_from_executable(bin/"lazygit", "completion", shells: [:bash, :zsh, :fish, :pwsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazygit -v")

    system "git", "init", "--initial-branch=main"

    s = testpath/"test.txt"
    with_test_process(bin/"lazygit", "-l", out: s.to_s, err: [:child, :out]) do
      sleep 2
      assert_match "Log file does not exist. Run `lazygit --debug` first to create the log file", s.read
    end
  end
end
