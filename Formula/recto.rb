class Recto < Formula
  desc "Minimal EPUB reader: two pages side by side, opened from the shell"
  homepage "https://poitch.github.io/recto/"
  url "https://github.com/poitch/recto/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "2be8d353d465f22d75f31a5eb7e7f444142707bc0d88846106f4d88b67131c59"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/poitch/recto.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/recto --version")
    (testpath/"book.epub").write "not a zip"
    assert_match "not an EPUB", shell_output("#{bin}/recto #{testpath}/book.epub 2>&1", 1)
  end
end
