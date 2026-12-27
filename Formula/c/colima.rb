class Colima < Formula
  desc "Container runtimes on MacOS (and Linux) with minimal setup"
  homepage "https://colima.run"
  url "https://github.com/abiosoft/colima.git",
      tag:      "v0.10.3",
      revision: "00f6c297e92a82c04a4ab507db0a61435650d7e8"
  license "MIT"
  head "https://github.com/abiosoft/colima.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/colima-0.10.3"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "1c5aee9fc5084f692048dbdd1f633b411247f90a128aeb522f7834d9decab4e5"
  end

  depends_on "go" => :build
  depends_on "lima"

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    project = "github.com/abiosoft/colima"
    ldflags = %W[
      -X #{project}/config.appVersion=#{version}
      -X #{project}/config.revision=#{Utils.git_head}
    ]
    system "go", "build", *std_go_args(ldflags:), "./cmd/colima"

    generate_completions_from_executable(bin/"colima", shell_parameter_format: :cobra)
  end

  service do
    run [opt_bin/"colima", "start", "-f"]
    keep_alive successful_exit: true
    stop_timeout 60
    environment_variables PATH: std_service_path_env
    error_log_path var/"log/colima.log"
    log_path var/"log/colima.log"
    working_dir Dir.home
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/colima version 2>&1")
    assert_match "colima is not running", shell_output("#{bin}/colima status 2>&1", 1)
  end
end
