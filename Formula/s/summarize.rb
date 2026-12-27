class Summarize < Formula
  desc "Multi-modal AI tool to extract and summarize content"
  homepage "https://summarize.sh"
  url "https://registry.npmjs.org/@steipete/summarize/-/summarize-0.31.1.tgz"
  sha256 "502efc607ef86047ca1e238f76fab47a08d18c2c91729552c67d055812433f0e"
  license "MIT"
  head "https://github.com/steipete/summarize.git", branch: "main"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/summarize-0.31.1"
    sha256 cellar: :any_skip_relocation, sonoma: "e8ba9cbc5043ae944aaa293282df160a47320cfbe877c1426832d25d13ac2c2d"
  end

  depends_on "ffmpeg"
  depends_on "node"
  depends_on "tesseract"
  depends_on "yt-dlp"

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/summarize --version")

    output = pipe_output("#{bin}/summarize - 2>&1", "Hello from Homebrew test.")
    assert_match "Hello from Homebrew test.", output
  end
end
