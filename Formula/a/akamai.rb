class Akamai < Formula
  desc "CLI toolkit for working with Akamai's APIs"
  homepage "https://github.com/akamai/cli"
  url "https://github.com/akamai/cli/archive/refs/tags/v2.0.6.tar.gz"
  sha256 "fb614f97f816a7517f94d46a4a3eca74459f12db22245a0a96e3325aa1f3308a"
  license "Apache-2.0"
  head "https://github.com/akamai/cli.git", branch: "master"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/akamai-2.0.6"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "fe3a87ba867c894a4600943fd21e101c469b9c88e5bc5d0f8d5f4fe4783339a6"
  end

  depends_on "go" => [:build, :test]

  # `test do` block installs a CLI package from GitHub
  allow_network_access! :test

  def fetch
    system "go", "mod", "download"
  end

  def install
    tags = %w[
      noautoupgrade
      nofirstrun
    ]
    system "go", "build", *std_go_args(tags:), "./cli"
  end

  test do
    assert_match "diagnostics", shell_output("#{bin}/akamai install diagnostics")
    system bin/"akamai", "uninstall", "diagnostics"
  end
end
