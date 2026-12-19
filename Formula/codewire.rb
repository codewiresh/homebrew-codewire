# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.101"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/23e6d5c2f7b02988674bdffe314c1120d059ee8aa5968bc4df76dbdb383da93b"
      sha256 "23e6d5c2f7b02988674bdffe314c1120d059ee8aa5968bc4df76dbdb383da93b"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/dda3d8a7e50646d797fa10e16b2b6d8af2bff1cb3d376d3ada578bf8d9615d2c"
      sha256 "dda3d8a7e50646d797fa10e16b2b6d8af2bff1cb3d376d3ada578bf8d9615d2c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/9a2d86c44c33cb41aab227c6a155fc6a7d968698c1f40e2786a8e9ecd7771c1c"
      sha256 "9a2d86c44c33cb41aab227c6a155fc6a7d968698c1f40e2786a8e9ecd7771c1c"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/e7b497303566661cbb498b9d720289f8a89f87b9f7a8883210ab9295dda0feeb"
      sha256 "e7b497303566661cbb498b9d720289f8a89f87b9f7a8883210ab9295dda0feeb"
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
