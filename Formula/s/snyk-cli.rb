class SnykCli < Formula
  desc "Scans and monitors projects for security vulnerabilities"
  homepage "https://snyk.io"
  url "https://registry.npmjs.org/snyk/-/snyk-1.1310.0.tgz"
  sha256 "03704ce8eab401df2229d1ebcf2c0aa60c9f6af48e3a0c1df1ac1bf253dd50b4"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/snyk-cli-1.1310.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "7fb7669e9bff36858611fe77bdcdb27f7f85417d61042d004cc4c9c19e15f2c8"
  end

  depends_on "node"

  allow_network_access! [:build, :test]

  def install
    # Highly dependents on npm scripts to install wrapper bin files
    system "npm", "install", *std_npm_args(ignore_scripts: false)
    bin.install_symlink libexec.glob("bin/*")

    # Remove x86-64 ELF binaries on incompatible platforms
    # TODO: Check if these should be built from source
    rm(libexec.glob("lib/node_modules/snyk/dist/cli/*.node")) if !OS.linux? || !Hardware::CPU.intel?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/snyk version")

    output = shell_output("#{bin}/snyk auth homebrew", 2)
    assert_match "authentication failed (timeout)", output
  end
end
