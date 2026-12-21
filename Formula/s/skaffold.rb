class Skaffold < Formula
  desc "Easy and Repeatable Kubernetes Development"
  homepage "https://skaffold.dev/"
  url "https://github.com/GoogleContainerTools/skaffold.git",
      tag:      "v2.26.0",
      revision: "49887556a799369da5721cb7e2149de6a7f1cfb3"
  license "Apache-2.0"
  compatibility_version 1
  head "https://github.com/GoogleContainerTools/skaffold.git", branch: "main"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/skaffold-2.26.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "2fcd53366d61f7b1d0a19089eec47557fa0b839286495a3ed5d133af138caf85"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "make"
    bin.install "out/skaffold"
    generate_completions_from_executable(bin/"skaffold", "completion")
  end

  test do
    (testpath/"Dockerfile").write "FROM scratch"
    output = shell_output("#{bin}/skaffold init --analyze").chomp
    assert_equal '{"builders":[{"name":"Docker","payload":{"path":"Dockerfile"}}]}', output
  end
end
