class Mdmerge < Formula
  desc "Merge Markdown files with a clickable table of contents"
  homepage "https://github.com/JoergBrors/mdmerge"
  url "https://github.com/JoergBrors/mdmerge/archive/refs/tags/v1.0.2.tar.gz"
  sha256 "c0420bef504fec4a59a013b76dbd8757d055ab84ab912ff021e378ba68e06629"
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
