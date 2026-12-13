# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.85"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/871b84b53ca6ff578d41939318f02f0f5fa57ba26239cbc2a187fda6587f0198"
      sha256 "871b84b53ca6ff578d41939318f02f0f5fa57ba26239cbc2a187fda6587f0198"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/e71b8e50bdb46efc85670f451b82640c0c9da41c195235a7f2d5490545aa0385"
      sha256 "e71b8e50bdb46efc85670f451b82640c0c9da41c195235a7f2d5490545aa0385"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/855ab38fa9195c736fecb432212548f7ab2cf8842aea7d54791ad746b5a4c07d"
      sha256 "855ab38fa9195c736fecb432212548f7ab2cf8842aea7d54791ad746b5a4c07d"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/e1f6aa265ecb76f404b2d3db8d13f0b94040b2e18263286c02c525fa495366d5"
      sha256 "e1f6aa265ecb76f404b2d3db8d13f0b94040b2e18263286c02c525fa495366d5"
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
