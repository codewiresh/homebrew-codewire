# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.135"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/f8d23f54048dc3cf0ecabb33b720d18ec5bf97eeeb1b1ece47097b98c297d487"
      sha256 "f8d23f54048dc3cf0ecabb33b720d18ec5bf97eeeb1b1ece47097b98c297d487"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/2e35e87bbe532674c01d3022ae1bb13891a063011ee79e1895d165fc05a2ff25"
      sha256 "2e35e87bbe532674c01d3022ae1bb13891a063011ee79e1895d165fc05a2ff25"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/8e10a5e8948aacfceb85ec86d16bba9337d43163cd061292956eab3e3b2e9d58"
      sha256 "8e10a5e8948aacfceb85ec86d16bba9337d43163cd061292956eab3e3b2e9d58"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/563d5bbf37a732de31ea238b24b23333daabfdb057ef84c7842e39477982b057"
      sha256 "563d5bbf37a732de31ea238b24b23333daabfdb057ef84c7842e39477982b057"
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
