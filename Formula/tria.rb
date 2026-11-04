class Tria < Formula
  desc "Sort documents with AI, never deleting or overwriting anything"
  homepage "https://tria.lyn.cat"
  url "https://github.com/startcat/tria/releases/download/v1.1.0/tria-1.1.0-macos.tar.gz"
  sha256 "07237d3464f556784cbcca4938028bded27dcdb8e7271fbaa77da68b0b266b67"
  license "Apache-2.0"

  depends_on macos: :sonoma

  def install
    bin.install "tria"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tria --version")
  end
end
