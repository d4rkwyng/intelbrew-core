class AgentDesktop < Formula
  desc "Native desktop automation CLI for AI agents"
  homepage "https://agent-browser.dev/desktop"
  url "https://github.com/vercel-labs/agent-desktop/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "72a7a29d44cb4f7786a1716acc4d6f81e9b2e038bb1ebeb9b797659c8508f8a9"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/agent-desktop-1.4.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "e107febe99236e1e44fc7c3a2f2e35d14639a06223ab67703a8c1c9e736a1fb9"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args(path: "src")
    path = OS.mac? ? "crates/macos" : "crates/linux"
    system "cargo", "install", *std_cargo_args(path:)
  end

  test do
    output = JSON.parse(shell_output("#{bin}/agent-desktop version"))
    assert_equal version.to_s, output.dig("data", "version")

    output = JSON.parse(shell_output("#{bin}/agent-desktop skills get desktop"))["data"]
    assert_equal "agent-desktop", output["skill"]
    assert_match "snapshot", output["content"]
  end
end
