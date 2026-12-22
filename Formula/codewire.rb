# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.109"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/3113a6c208cb7c4a093108c08b3f4bc67ebae4a92b50cd6054430860f1a69e60"
      sha256 "3113a6c208cb7c4a093108c08b3f4bc67ebae4a92b50cd6054430860f1a69e60"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/bc3f0cc898a8f003969f073ba95239210bef5d0b0b9fb1cb56bf06eaa378e590"
      sha256 "bc3f0cc898a8f003969f073ba95239210bef5d0b0b9fb1cb56bf06eaa378e590"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/22e1db009f92f060357cd5dd745f0d45cdd70acce7493dffd3bd6a74b584ca9a"
      sha256 "22e1db009f92f060357cd5dd745f0d45cdd70acce7493dffd3bd6a74b584ca9a"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/a976cd4da104a557f7e7e346e5e816fed8937bb117b5ae82b06c3a7f2abee611"
      sha256 "a976cd4da104a557f7e7e346e5e816fed8937bb117b5ae82b06c3a7f2abee611"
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
