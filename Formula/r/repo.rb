class Repo < Formula
  include Language::Python::Shebang

  desc "Repository tool for Android development"
  homepage "https://source.android.com/source/developing.html"
  url "https://gerrit.googlesource.com/git-repo.git",
      tag:      "v2.74.1",
      revision: "83eb32ef8758d5f89bdc7237b7513e40cadd1409"
  license "Apache-2.0"
  version_scheme 1

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/repo-2.74.1"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "2342aa0b4f11de0b363aae0899e59b21bdc39d70a6d8dfe06b5b3f0c6759fae3"
  end

  uses_from_macos "python"

  deny_network_access!

  def install
    bin.install "repo"
    doc.install (buildpath/"docs").children
    bash_completion.install "completion.bash" => "repo" if OS.linux? # needs GNU sed
    zsh_completion.install "completion.zsh" => "_repo"
    man1.install Utils::Gzip.compress(*Dir["man/*.1"])

    rewrite_shebang detected_python_shebang(use_python_from_path: true), bin/"repo"
  end

  test do
    assert_match "usage:", shell_output("#{bin}/repo help 2>&1")
  end
end
