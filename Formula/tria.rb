class Tria < Formula
  desc "Sort documents with AI, never deleting or overwriting anything"
  homepage "https://tria.lyn.cat"
  url "https://github.com/startcat/tria/releases/download/v1.2.0/tria-1.2.0-macos.tar.gz"
  sha256 "b443eca118430fc93809a8d009d29eba1fa4f38e06d1c79f201e1fe286c5e64c"
  license "Apache-2.0"

  depends_on macos: :sonoma

  def install
    bin.install "tria"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tria --version")
  end
end
