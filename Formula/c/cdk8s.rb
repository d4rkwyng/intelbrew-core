class Cdk8s < Formula
  desc "Define k8s native apps and abstractions using object-oriented programming"
  homepage "https://cdk8s.io/"
  url "https://registry.npmjs.org/cdk8s-cli/-/cdk8s-cli-2.207.102.tgz"
  sha256 "314d279b77690eef0a8696b9ba1d014831d5d7ba3b27a7eb4f897256288063e6"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/cdk8s-2.207.102"
    sha256 cellar: :any_skip_relocation, sonoma: "129853130b35beb6705237b52289c596947ec28197e41806d29095edca5daa03"
  end

  depends_on "node"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    output = shell_output("#{bin}/cdk8s init python-app 2>&1", 1)
    assert_match "Initializing a project from the python-app template", output
  end
end
