class Livekit < Formula
  desc "Scalable, high-performance WebRTC server"
  homepage "https://livekit.io"
  url "https://github.com/livekit/livekit/archive/refs/tags/v1.14.1.tar.gz"
  sha256 "89382b8770c6da8e1ee1f5b61144582b152fe42ecc12ccb35b7bba9508767f73"
  license "Apache-2.0"
  head "https://github.com/livekit/livekit.git", branch: "master"

  # Upstream creates releases that use a stable tag (e.g., `v1.2.3`) but are
  # labeled as "pre-release" on GitHub before the version is released, so it's
  # necessary to use the `GithubLatest` strategy.
  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/livekit-1.14.1"
    sha256 cellar: :any_skip_relocation, sonoma: "8799135eab138b6d88c67921d10ad0411971f535acd08f7c7ef52bf92682da35"
  end

  depends_on "go" => :build

  # `test do` block runs a local server
  allow_network_access! :test

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args(output: bin/"livekit-server"), "./cmd/server"
  end

  test do
    http_port = free_port
    random_key = "R4AA2dwX3FrMbyY@My3X&Hsmz7W)LuQy"
    with_test_process(bin/"livekit-server", "--keys", "test: #{random_key}", "--config-body", "port: #{http_port}") do
      sleep 3
      assert_match "OK", shell_output("curl -s http://localhost:#{http_port}")
    end

    output = shell_output("#{bin}/livekit-server --version")
    assert_match "livekit-server version #{version}", output
  end
end
