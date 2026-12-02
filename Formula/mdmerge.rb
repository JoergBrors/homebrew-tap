class Mdmerge < Formula
  desc "Merge Markdown files with a clickable table of contents"
  homepage "https://github.com/JoergBrors/mdmerge"
  url "https://github.com/JoergBrors/mdmerge/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "44140bd9339aac27fbda24cf569fee217f2016ccc2aa165f3b95ebb4745e1870"
  license "MIT"

  depends_on :macos

  def install
    bin.install "bin/mdmerge"
  end

  test do
    (testpath/"source/sub").mkpath
    (testpath/"source/one.md").write("# One\n")
    (testpath/"source/sub/two.MD").write("# Two\n")
    system bin/"mdmerge", testpath/"source", testpath/"merged.md"
    merged = (testpath/"merged.md").read
    assert_match "[sub/two.MD](#mdmerge-0002)", merged
    assert_match "# Two", merged
    system bin/"mdmerge", "--norecursive", testpath/"source", testpath/"flat.md"
    refute_match "# Two", (testpath/"flat.md").read
    assert_equal version.to_s, shell_output("#{bin}/mdmerge --version").strip
  end
end
