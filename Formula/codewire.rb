# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.83"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/e80e52e70be941f6e32f1ae22387c07f65b74a08f3b2581ff2da44e02a690ebf"
      sha256 "e80e52e70be941f6e32f1ae22387c07f65b74a08f3b2581ff2da44e02a690ebf"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/f6da638cbc2fc6ff9dad4aa11962e892f18ece5c3c8dbbea42836a28c947a399"
      sha256 "f6da638cbc2fc6ff9dad4aa11962e892f18ece5c3c8dbbea42836a28c947a399"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/070ef7966b1d8f5b0da10a616611f0ccc1494e29f5083762c49ea14effb3cc41"
      sha256 "070ef7966b1d8f5b0da10a616611f0ccc1494e29f5083762c49ea14effb3cc41"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/fd2d29ab2a260ceedc0000270c908544add0e4b80146c5c6d66e70b8e6ed6018"
      sha256 "fd2d29ab2a260ceedc0000270c908544add0e4b80146c5c6d66e70b8e6ed6018"
    end
  end

  def install
    # The blob URL has no file name, so the download is the only file staged.
    downloads = buildpath.children.select(&:file?)
    odie "expected exactly one downloaded cw binary" if downloads.length != 1
    downloads.first.chmod 0755
    bin.install downloads.first => "cw"
    generate_completions_from_executable(bin/"cw", "completion")
  end

  def caveats
    <<~EOS
      Get started with:
        cw setup
    EOS
  end

  test do
    assert_match "cw v#{version}", shell_output("#{bin}/cw --version")
  end
end
