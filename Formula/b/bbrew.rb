class Bbrew < Formula
  desc "TUI for managing Homebrew, Flatpak, and Mac App Store packages"
  homepage "https://bold-brew.com"
  url "https://github.com/Valkyrie00/bold-brew/archive/refs/tags/v2.4.0.tar.gz"
  sha256 "17f131bdd89dd3e9c0d9b2477a1af005492086ca9d1e2eabfe17a7d354092249"
  license "MIT"
  head "https://github.com/Valkyrie00/bold-brew.git", branch: "main"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/bbrew-2.4.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "9d788544a52674ea088bfd26ea9534e913d6a01b47d00d713dca3657cc3c16e5"
  end

  depends_on "go" => :build

  # `test do` block fetches data from formulae.brew.sh
  allow_network_access! :test

  def fetch
    system "go", "mod", "download"
  end

  def install
    ldflags = "-X bbrew/internal/services.AppVersion=#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/bbrew"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bbrew -v")

    output = shell_output("#{bin}/bbrew -f #{testpath}/nonexistent.Brewfile 2>&1", 1)
    assert_match "brewfile not found", output

    ENV["TERM"] = "xterm"
    require "pty"
    PTY.spawn(bin/"bbrew") do |r, _w, pid|
      r.winsize = [80, 43]
      sleep 7
      Process.kill "TERM", pid
      assert_match "Bold Brew", r.read_nonblock(512)
    end
  end
end
