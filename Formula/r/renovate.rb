class Renovate < Formula
  desc "Automated dependency updates. Flexible so you don't need to be"
  homepage "https://github.com/renovatebot/renovate"
  url "https://registry.npmjs.org/renovate/-/renovate-45.47.4.tgz"
  sha256 "2969257c3ac6aa93e80cc79000d9500c9b7eef511545ca20e7ceb386267df2fe"
  license "AGPL-3.0-only"

  livecheck do
    throttle days: 1
  end

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/renovate-45.47.4"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "036234eab1a6df663a219222c868f5ed7d0d92e5fe136ca0f511389c750db65e"
  end

  depends_on "node"

  uses_from_macos "git", since: :monterey # needs git >= 2.33.0 (Apple Git-136)

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    # Renovate filters child env vars, so Homebrew's git shim cannot run.
    ENV.remove "PATH", HOMEBREW_SHIMS_PATH/"shared"
    system bin/"renovate", "--platform=local", "--enabled=false"
  end
end
