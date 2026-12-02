# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.48"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/cdce1b9ab085f92b429c3a47f70996ff4daabd9b7566e613c2d3bb4a529d8cd7"
      sha256 "cdce1b9ab085f92b429c3a47f70996ff4daabd9b7566e613c2d3bb4a529d8cd7"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/8ab3ed0bd1ed55a4c8fb7438b122ef5d09a98d89344beefb0b19b89bc6f0805e"
      sha256 "8ab3ed0bd1ed55a4c8fb7438b122ef5d09a98d89344beefb0b19b89bc6f0805e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/1c481f765ea879ffdf93c03dfc9f38717a1492f8db8238c408b7213fc7a1acac"
      sha256 "1c481f765ea879ffdf93c03dfc9f38717a1492f8db8238c408b7213fc7a1acac"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/49613db01e089be900f1b4c0c3802f75829adea6308470500d7a0b3bebf36029"
      sha256 "49613db01e089be900f1b4c0c3802f75829adea6308470500d7a0b3bebf36029"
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
