class Heroku < Formula
  desc "CLI for Heroku"
  homepage "https://www.npmjs.com/package/heroku/"
  url "https://registry.npmjs.org/heroku/-/heroku-11.15.0.tgz"
  sha256 "254fb5fc95d082112eb04d29565ff832f09b825933ab3e67fb97b6ee616f8cc8"
  license "ISC"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/heroku-11.15.0"
    rebuild 1
    sha256 cellar: :any, sonoma: "f6a4d8f81ca07df844fac644bb98a3cae9a0ac64d2e904e5ac6cbb17508bf6e3"
  end

  depends_on "node"

  on_macos do
    depends_on "terminal-notifier"
  end

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")

    node_modules = libexec/"lib/node_modules/heroku/node_modules"

    os = OS.kernel_name.downcase
    arch = Hardware::CPU.intel? ? "x64" : Hardware::CPU.arch.to_s
    node_modules.glob("{bare-buffer,bare-fs,bare-path,bare-os,bare-url}/prebuilds/*")
                .each { |dir| rm_r(dir) if dir.basename.to_s != "#{os}-#{arch}" }

    # Replace universal binaries with their native slices.
    deuniversalize_machos
  end

  test do
    assert_match "Error: not logged in", shell_output("#{bin}/heroku auth:whoami 2>&1", 100)
  end
end
