# Template for satanmoo/homebrew-tap (Formula/ebook-capture.rb).
# .github/workflows/release.yml fills in 0.4.0 and 94891e5fef6abf06e802bc5ed8ee039bc63f4d2393976abc769a7cb8bad41ba5 and commits
# the result to the tap on every release; don't edit the tap's copy by hand.
class EbookCapture < Formula
  desc "Capture ebook pages from 교보도서관 or a Chrome web viewer into a PDF"
  homepage "https://github.com/satanmoo/ebook-capture"
  url "https://github.com/satanmoo/ebook-capture/releases/download/v0.4.0/ebook-capture-v0.4.0-macos.tar.gz"
  version "0.4.0"
  sha256 "94891e5fef6abf06e802bc5ed8ee039bc63f4d2393976abc769a7cb8bad41ba5"
  license "MIT"

  depends_on macos: :sonoma

  def install
    bin.install "ebook-capture"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/ebook-capture --version").strip
  end
end
