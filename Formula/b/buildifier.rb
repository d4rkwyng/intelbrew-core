class Buildifier < Formula
  desc "Format bazel BUILD files with a standard convention"
  homepage "https://github.com/bazelbuild/buildtools"
  url "https://github.com/bazelbuild/buildtools/archive/refs/tags/v10.3.0.tar.gz"
  sha256 "702c430e765721c7936e60904bbd61d66a1830940caefc03b8f0df08281a50f1"
  license "Apache-2.0"
  head "https://github.com/bazelbuild/buildtools.git", branch: "main"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/buildifier-10.3.0"
    sha256 cellar: :any_skip_relocation, sonoma: "ec83032b33ed764fd6ce19e9dc3c2433b42eaff7b254d8a7cb015af8d0d1f27c"
  end

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args, "./buildifier"
  end

  test do
    touch testpath/"BUILD"
    system bin/"buildifier", "-mode=check", "BUILD"
  end
end
