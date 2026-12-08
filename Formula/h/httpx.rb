class Httpx < Formula
  desc "Fast and multi-purpose HTTP toolkit"
  homepage "https://github.com/projectdiscovery/httpx"
  url "https://github.com/projectdiscovery/httpx/archive/refs/tags/v1.13.1.tar.gz"
  sha256 "5328233f37ca60c7078a9113f43794ada660b7af76b3db59d5d29c917923a5c0"
  license "MIT"
  head "https://github.com/projectdiscovery/httpx.git", branch: "dev"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/httpx-1.13.1"
    sha256 cellar: :any_skip_relocation, sonoma: "33d884dd12bb7b2918cfc81db675260a9a41502e72e41aed719b136ca0a71a5b"
  end

  depends_on "go" => :build

  # `test do` block probes example.org
  allow_network_access! :test

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args, "./cmd/httpx"
  end

  test do
    output = JSON.parse(shell_output("#{bin}/httpx -silent -title -json -u example.org"))
    assert_equal 200, output["status_code"]
    assert_equal "Example Domain", output["title"]
  end
end
