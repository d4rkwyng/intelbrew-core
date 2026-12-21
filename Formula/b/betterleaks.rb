class Betterleaks < Formula
  desc "Secrets scanner built for configurability and speed"
  homepage "https://betterleaks.com"
  url "https://github.com/betterleaks/betterleaks/archive/refs/tags/v2.0.3.tar.gz"
  sha256 "ed864ac46d9a660fdc2e5d1c71887aff337cf69fce283bd60ad8321ce46963e5"
  license "MIT"
  head "https://github.com/betterleaks/betterleaks.git", branch: "main"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/betterleaks-2.0.3"
    sha256 cellar: :any_skip_relocation, sonoma: "6d9cb26a7c72ecb4c0f1510f39a5f6b45dec3b4aaa5e50ce44bb785bcf1ceeba"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    ldflags = "-X github.com/betterleaks/betterleaks/v2/version.Version=#{version}"
    system "go", "build", *std_go_args(ldflags:)
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/betterleaks --version")

    (testpath/"betterleaks.toml").write <<~TOML
      title = "test-config"

      [[rules]]
      id = "custom-secret"
      regex = '''SECRET_[A-Z0-9]{8}'''
    TOML

    (testpath/"secrets.txt").write "prefix SECRET_ABC12345 suffix"

    report = testpath/"report.json"
    output = shell_output(
      "#{bin}/betterleaks fs --silent --log-level error " \
      "--config #{testpath}/betterleaks.toml " \
      "--output #{report} #{testpath}/secrets.txt 2>&1",
      1,
    )
    assert_empty output

    findings = JSON.parse(report.read)["findings"]
    assert_equal 1, findings.length
    assert_equal "custom-secret", findings.first["rule_id"]
  end
end
