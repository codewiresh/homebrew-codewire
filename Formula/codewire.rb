# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.116"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/94838939fdfb8ed57cbd6266a2bf1b736ca9056ce5992baef67a6dbeefe7f078"
      sha256 "94838939fdfb8ed57cbd6266a2bf1b736ca9056ce5992baef67a6dbeefe7f078"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/bd775a139fb6cdf567a9eba43476b20bcb2ab7ef446af6e54accb33ffbb3dd8e"
      sha256 "bd775a139fb6cdf567a9eba43476b20bcb2ab7ef446af6e54accb33ffbb3dd8e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/29afccd5de44e8c399d128ddf5f903aa114a4801abfda0e3ba7959cb8cdea413"
      sha256 "29afccd5de44e8c399d128ddf5f903aa114a4801abfda0e3ba7959cb8cdea413"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/4f5f0c073ac2d873cd508350b7a91af3b58cc9011ee6b1559a690a9b9b820312"
      sha256 "4f5f0c073ac2d873cd508350b7a91af3b58cc9011ee6b1559a690a9b9b820312"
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
