# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.108"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/1aeb5039501d08c2fd77b30562b183e971ed78481f845efa2df62ecfe99acc5a"
      sha256 "1aeb5039501d08c2fd77b30562b183e971ed78481f845efa2df62ecfe99acc5a"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/e31ad2106a815d5955d0a683f10ebb9e9b092039151d9b1dcffbf6ee7ed8f796"
      sha256 "e31ad2106a815d5955d0a683f10ebb9e9b092039151d9b1dcffbf6ee7ed8f796"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/6361141d7cc19f7a557c0730b70f1aabc1e348bb164c4262ac4dcdaa22fc0422"
      sha256 "6361141d7cc19f7a557c0730b70f1aabc1e348bb164c4262ac4dcdaa22fc0422"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/cb159f8e8100a72adc4d00d4aefe98d698265ee8531fa24dcab8a3d6b39d0dfc"
      sha256 "cb159f8e8100a72adc4d00d4aefe98d698265ee8531fa24dcab8a3d6b39d0dfc"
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
