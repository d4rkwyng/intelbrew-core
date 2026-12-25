class Witr < Formula
  desc "Why is this running?"
  homepage "https://github.com/pranshuparmar/witr"
  url "https://github.com/pranshuparmar/witr/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "cca75c768d15d535302ddfb7caaf2932a06f2a791718b0c126468844f9635ef5"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/witr-0.5.0"
    sha256 cellar: :any_skip_relocation, sonoma: "f6cfdf21791f475f10135b10654a7da61d7f054e6605b3918a7c849d812403ec"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version} -X main.commit=#{tap.user} -X main.buildDate=#{time.iso8601}"), "./cmd/witr"
    generate_completions_from_executable(bin/"witr", "completion")
    man1.install "docs/cli/witr.1"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/witr --version")
    assert_match "process 99999999 does not exist", shell_output("#{bin}/witr --pid 99999999 2>&1", 2)
  end
end
