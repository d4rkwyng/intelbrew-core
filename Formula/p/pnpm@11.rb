class PnpmAT11 < Formula
  desc "Fast, disk space efficient package manager"
  homepage "https://pnpm.io/"
  url "https://registry.npmjs.org/pnpm/-/pnpm-11.29.2.tgz"
  sha256 "41748743a3604ad17861bb7571e730fc85c8ffa8e3bacce66525b78385522113"
  license "MIT"
  compatibility_version 1

  livecheck do
    url "https://registry.npmjs.org/pnpm/latest-11"
    strategy :json do |json|
      json["version"]
    end
  end

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/pnpm@11-11.29.2"
    sha256 cellar: :any, sonoma: "55754598f53056643cc72ba125f3dc46c936b45fc5e4020eb2a57d0e9a7abef5"
  end

  keg_only :versioned_formula

  # https://github.com/pnpm/pnpm/blob/main/SECURITY.md
  deprecate! date: "2027-04-30", because: :unsupported
  disable! date: "2028-04-30", because: :unsupported

  depends_on "node" => [:build, :test]

  # downloads npm packages during install
  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
    bin.install_symlink bin/"pnpm" => "pnpm@11"
    bin.install_symlink bin/"pnpx" => "pnpx@11"

    generate_completions_from_executable(bin/"pnpm", "completion")

    # remove non-native architecture pre-built binaries
    (libexec/"lib/node_modules/pnpm/dist").glob("**/reflink.*.node").each do |f|
      next if f.arch == Hardware::CPU.arch

      rm f
    end
  end

  def caveats
    <<~EOS
      pnpm requires a Node installation to function. You can install one with:
        brew install node
    EOS
  end

  test do
    system bin/"pnpm", "init"
    assert_path_exists testpath/"package.json", "package.json must exist"
  end
end
