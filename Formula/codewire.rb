# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.131"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/c2c42cb5e050abc624f8c7527fb08b135d87e3ca0edda6d1812301957ab0f95d"
      sha256 "c2c42cb5e050abc624f8c7527fb08b135d87e3ca0edda6d1812301957ab0f95d"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/95305090f5e1a8b68b8582bc4c6274f29916cf691dd02c9f8b5bc46f5730e485"
      sha256 "95305090f5e1a8b68b8582bc4c6274f29916cf691dd02c9f8b5bc46f5730e485"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/717eefae3431335b27ce4fa75189b9baee12609c4a760fba86774c696c3d9c6d"
      sha256 "717eefae3431335b27ce4fa75189b9baee12609c4a760fba86774c696c3d9c6d"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/9943f0970c381ddf8610e58b3820cc96228db22097ba897d8a4472faf5e30882"
      sha256 "9943f0970c381ddf8610e58b3820cc96228db22097ba897d8a4472faf5e30882"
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
