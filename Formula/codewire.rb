# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.144"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/d5d3d9d04fe425365d10758c9264f870d63a304111b61415bdb6c4d7961d9942"
      sha256 "d5d3d9d04fe425365d10758c9264f870d63a304111b61415bdb6c4d7961d9942"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/6b5a64167ac4e551d1bda8a5afb9d7120250d4078278590c95d2801fde635253"
      sha256 "6b5a64167ac4e551d1bda8a5afb9d7120250d4078278590c95d2801fde635253"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/8288625e85a0bb5641b3e6b4d0134e30d3b8c21c0ca7a1d9d516205567222028"
      sha256 "8288625e85a0bb5641b3e6b4d0134e30d3b8c21c0ca7a1d9d516205567222028"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/6e7158808def5cac5c108632a9a05603ed363adfc242f27db89888240512b909"
      sha256 "6e7158808def5cac5c108632a9a05603ed363adfc242f27db89888240512b909"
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
