class Lego < Formula
  desc "Let's Encrypt client and ACME library"
  homepage "https://go-acme.github.io/lego/"
  url "https://github.com/go-acme/lego/archive/refs/tags/v5.10.2.tar.gz"
  sha256 "04805cde4c0f15c4da48786f0e508e4e1460d0f0f4d49f2ed4376e77b8febc8c"
  license "MIT"
  head "https://github.com/go-acme/lego.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/lego-5.10.2"
    sha256 cellar: :any_skip_relocation, sonoma: "c5c929743afc44a160d1a510531f2b209b91448ea78b8c1a7ad566c29cf0d76a"
  end

  depends_on "go" => :build

  allow_network_access! :test

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}")
  end

  test do
    output = shell_output("#{bin}/lego run -a --email test@brew.sh --dns digitalocean -d brew.test 2>&1", 1)
    assert_match "some credentials information are missing: DO_AUTH_TOKEN", output

    (testpath/".lego.yml").write <<~YAML
      challenges:
        dns:
          dns:
            provider: digitalocean
      certificates:
        brew:
          challenge: dns
          domains:
            - brew.test
    YAML
    assert_match "The configuration file is valid", shell_output("#{bin}/lego validate 2>&1")

    assert_match version.to_s, shell_output("#{bin}/lego -v")
  end
end
