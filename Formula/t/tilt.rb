class Tilt < Formula
  desc "Define your dev environment as code. For microservice apps on Kubernetes"
  homepage "https://tilt.dev/"
  url "https://github.com/tilt-dev/tilt.git",
      tag:      "v0.38.0",
      revision: "56d5c6be58a630cee75c8ab96429b280e3b00aa4"
  license "Apache-2.0"
  head "https://github.com/tilt-dev/tilt.git", branch: "master"

  no_autobump! because: :bumped_by_upstream

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/tilt-0.38.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "60214f477bc94e760cbe610709ba608208a4089fdf6934537a407ac19cc2e57b"
  end

  depends_on "go" => :build
  depends_on "node" => :build
  depends_on "yarn" => :build

  deny_network_access!

  def fetch
    # Go dependencies are vendored, so only the frontend assets need
    # downloading; bundling them downloads yarn and npm packages.
    cd "web" do
      system "yarn", "install", "--immutable"
    end
  end

  def install
    ENV["CGO_ENABLED"] = "1"

    ldflags = %W[
      -X main.version=#{version}
      -X main.commit=#{Utils.git_head}
      -X main.date=#{time.iso8601}
    ]
    cd "web" do
      system "yarn", "build"
      (buildpath/"pkg/assets/build").install Pathname("build").children
    end
    system "go", "build", *std_go_args(ldflags:), "./cmd/tilt"

    generate_completions_from_executable(bin/"tilt", shell_parameter_format: :cobra)
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tilt version")

    assert_match "Error: No tilt apiserver found: tilt-default", shell_output("#{bin}/tilt api-resources 2>&1", 1)
  end
end
