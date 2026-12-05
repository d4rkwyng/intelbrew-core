class Subfinder < Formula
  desc "Subdomain discovery tool"
  homepage "https://projectdiscovery.io"
  url "https://github.com/projectdiscovery/subfinder/archive/refs/tags/v2.17.0.tar.gz"
  sha256 "f9fffdfac6b9668eb8497e661a6ccd24cf83a0f459a41902ad0a782e63b39a2b"
  license "MIT"
  head "https://github.com/projectdiscovery/subfinder.git", branch: "dev"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/subfinder-2.17.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "db143eb2414abceaa2824186deb04477b13640a76d28dc7de5413a5d0491a5f2"
  end

  depends_on "go" => :build

  # `test do` block performs DNS enumeration
  allow_network_access! :test

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args, "./cmd/subfinder"
  end

  test do
    assert_match "docs.brew.sh", shell_output("#{bin}/subfinder -d brew.sh")

    # upstream issue, https://github.com/projectdiscovery/subfinder/issues/1124
    config_prefix = if OS.mac?
      testpath/"Library/Application Support/subfinder"
    else
      testpath/".config/subfinder"
    end

    assert_path_exists config_prefix/"config.yaml"
    assert_path_exists config_prefix/"provider-config.yaml"

    assert_match version.to_s, shell_output("#{bin}/subfinder -version 2>&1")
  end
end
