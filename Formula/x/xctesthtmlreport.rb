class Xctesthtmlreport < Formula
  desc "Xcode-like HTML report for Unit and UI Tests"
  homepage "https://github.com/XCTestHTMLReport/XCTestHTMLReport"
  url "https://github.com/XCTestHTMLReport/XCTestHTMLReport/archive/refs/tags/v4.0.1.tar.gz"
  sha256 "24cabfdb34107f4fc0a0ea3829129fd297f126fde7697a079e2b95fc427cf25b"
  license "MIT"
  head "https://github.com/XCTestHTMLReport/XCTestHTMLReport.git", branch: "main"

  bottle do
    root_url "https://github.com/d4rkwyng/intelbrew-core/releases/download/xctesthtmlreport-4.0.1"
    rebuild 1
    sha256 cellar: :any_skip_relocation, sonoma: "8fe6cdb09871a262c7adeddb68cec49e5db2a638f30dcad04a515210d998f4cd"
  end

  depends_on :macos
  depends_on xcode: "16.0"
  uses_from_macos "swift"

  resource "homebrew-testdata", :test do
    url "https://pub-0b56a3a43f5b4adc91c743afc384fe1a.r2.dev/SanityResults.xcresult.tar.gz"
    sha256 "e04a42a99dc05910aa31e6819016e5a481553d27d0dde121840f36fdb58e57b7"
  end

  # `test do` block downloads a test fixture resource
  allow_network_access! :test

  def fetch
    # SwiftPM tries to apply its own sandbox, which cannot nest inside the
    # build sandbox; Homebrew's sandbox still confines the whole process.
    system "swift", "package", "resolve", "--disable-sandbox"
  end

  def install
    system "swift", "build", *std_swift_args
    bin.install ".build/release/xchtmlreport"
    generate_completions_from_executable(bin/"xchtmlreport", "--generate-completion-script")
  end

  test do
    resource("homebrew-testdata").stage("SanityResult.xcresult")
    # It will generate an index.html file
    # Intelbrew: brew's sandbox denies Xcode 16.2 its cache and the attachments' temp dir.
    ENV["CFFIXED_USER_HOME"] = testpath
    system bin/"xchtmlreport", "--lenient", "-r", "SanityResult.xcresult"
    assert_path_exists testpath/"index.html"
    assert_match "testOne", (testpath/"index.html").read
  end
end
