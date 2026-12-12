# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.78"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/b7d54b2f2a1504395ff48d250435ce6f9ca8a7f51147de89ad69ec3d2535d7a9"
      sha256 "b7d54b2f2a1504395ff48d250435ce6f9ca8a7f51147de89ad69ec3d2535d7a9"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/acc85ed5ee26f28fa77a3fc89f1a257cbb11b046a1828e17e67b98ea938739cb"
      sha256 "acc85ed5ee26f28fa77a3fc89f1a257cbb11b046a1828e17e67b98ea938739cb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/c312aeee4213730f7937deaba1289e9a6a654bfafcf91926fb9ddbcb68a9e22c"
      sha256 "c312aeee4213730f7937deaba1289e9a6a654bfafcf91926fb9ddbcb68a9e22c"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/1e40683a3cfbfb55480827cd681fb9724a123adcc8b8fabeac5a4568b406c434"
      sha256 "1e40683a3cfbfb55480827cd681fb9724a123adcc8b8fabeac5a4568b406c434"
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
