# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.59"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/7b29e5fddc4ef81936656434e67ac92ff919f4da62ace0c551363b629a439131"
      sha256 "7b29e5fddc4ef81936656434e67ac92ff919f4da62ace0c551363b629a439131"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/7ae287a7d867e69964f7a36454a11c9ace90395fa372d45e7f89e5e333e8c7a9"
      sha256 "7ae287a7d867e69964f7a36454a11c9ace90395fa372d45e7f89e5e333e8c7a9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/e80d5e0f313adb7cc7b0cab52f2145383971d73b6c0ea3984a8a747f353f2f04"
      sha256 "e80d5e0f313adb7cc7b0cab52f2145383971d73b6c0ea3984a8a747f353f2f04"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/0a9cd1961786ec4ef21b82e98b78538427b4beaf8e16c6633c650c8b70f2f314"
      sha256 "0a9cd1961786ec4ef21b82e98b78538427b4beaf8e16c6633c650c8b70f2f314"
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
