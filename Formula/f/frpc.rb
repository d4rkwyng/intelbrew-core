class Frpc < Formula
  desc "Client app of fast reverse proxy to expose a local server to the internet"
  homepage "https://github.com/fatedier/frp"
  url "https://github.com/fatedier/frp/archive/refs/tags/v0.73.0.tar.gz"
  sha256 "3ddbe2aadc56d43004a5ac140829731648e14de2fb7e443a00b3e6b3a69060fd"
  license "Apache-2.0"
  compatibility_version 1
  head "https://github.com/fatedier/frp.git", branch: "dev"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/frpc-0.73.0"
    sha256 cellar: :any_skip_relocation, sonoma: "306ed2ee0543362b2da610b976f5e4acbd013864d2da17b3e813a95206a48cd4"
  end

  depends_on "go" => :build
  depends_on "node" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
    cd "web/frpc" do
      system "npm", "install", *std_npm_args(prefix: false)
    end
  end

  def install
    cd "web/frpc" do
      system "npm", "--offline", "run", "build-only"
    end

    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(tags: "frpc"), "./cmd/frpc"
    (etc/"frp").install "conf/frpc.toml"

    generate_completions_from_executable(bin/"frpc", "completion")
  end

  service do
    run [opt_bin/"frpc", "-c", etc/"frp/frpc.toml"]
    keep_alive true
    error_log_path var/"log/frpc.log"
    log_path var/"log/frpc.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/frpc -v")
    assert_match "Commands", shell_output("#{bin}/frpc help")
    assert_match "name should not be empty", shell_output("#{bin}/frpc http", 1)
  end
end
