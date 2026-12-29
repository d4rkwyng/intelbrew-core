class Codeburn < Formula
  desc "See where your AI coding tokens go - by task, tool, model, and project"
  homepage "https://codeburn.app/"
  url "https://registry.npmjs.org/codeburn/-/codeburn-0.10.1.tgz"
  sha256 "2790731c438da88430bd931ff91cc0599da5858e25458309ec856ead5c78aa12"
  license "MIT"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/codeburn-0.10.1"
    sha256 cellar: :any_skip_relocation, sonoma: "d5906c07bc0599b4b8f4c2337d5a459a501fcc8f2b7329904d1f830762382a2f"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    output = shell_output("#{bin}/codeburn report --period today --format json")
    assert_match "\"generated\"", output
    assert_match "\"period\":", output
    assert_match "\"overview\"", output
  end
end
