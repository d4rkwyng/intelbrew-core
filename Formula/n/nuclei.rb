class Nuclei < Formula
  desc "HTTP/DNS scanner configurable via YAML templates"
  homepage "https://docs.projectdiscovery.io/tools/nuclei/overview"
  url "https://github.com/projectdiscovery/nuclei/archive/refs/tags/v3.12.0.tar.gz"
  sha256 "5407ae8b0b2e797edecb915561a5e9dfea223f2d6461586edec52970b6894412"
  license "MIT"
  head "https://github.com/projectdiscovery/nuclei.git", branch: "dev"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/nuclei-3.12.0"
    sha256 cellar: :any_skip_relocation, sonoma: "655f18eddf1015a9a5731f8d0dd9502ec65e9d90f8ca6d8d8bad36d1cd356592"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args, "./cmd/nuclei"
  end

  test do
    output = shell_output("#{bin}/nuclei -scan-all-ips -disable-update-check example.com 2>&1", 1)
    assert_match "No results found", output

    assert_match version.to_s, shell_output("#{bin}/nuclei -version 2>&1")
  end
end
