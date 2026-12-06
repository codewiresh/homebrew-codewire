# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.60"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/702c5f6204d28f3c0d00126800bc71121b0d314d0ffc9cd3231fba1321741ee6"
      sha256 "702c5f6204d28f3c0d00126800bc71121b0d314d0ffc9cd3231fba1321741ee6"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/fc96b6aa43d1857e03e95f5d3f9c650624d22de467f6d6891099fd2229d2b407"
      sha256 "fc96b6aa43d1857e03e95f5d3f9c650624d22de467f6d6891099fd2229d2b407"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/694f1f9a55c9d90cb796a92f0f03fc949cf8640597ef222e9cd4d882c6bd37a1"
      sha256 "694f1f9a55c9d90cb796a92f0f03fc949cf8640597ef222e9cd4d882c6bd37a1"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/40593751a85006d21807fa4c4de1ea49c097a8291f1272f0ad3be71f5bfe9397"
      sha256 "40593751a85006d21807fa4c4de1ea49c097a8291f1272f0ad3be71f5bfe9397"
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
