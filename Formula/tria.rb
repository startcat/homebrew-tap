class Tria < Formula
  desc "Sort documents with AI, never deleting or overwriting anything"
  homepage "https://tria.lyn.cat"
  url "https://github.com/startcat/tria/releases/download/v1.2.1/tria-1.2.1-macos.tar.gz"
  sha256 "a9e66428dcf023cfd7b5dcfc25276a50e2c6b95ebb78cd25e0cb0206d014f3da"
  license "Apache-2.0"

  depends_on macos: :sonoma

  def install
    bin.install "tria"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tria --version")
  end
end
