# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.145"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/7ded3b314433ab0bb926f4659c2423d4e08534622a336716ebf1015d40459e6f"
      sha256 "7ded3b314433ab0bb926f4659c2423d4e08534622a336716ebf1015d40459e6f"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/05d73929dce9b835c3e68c5b376e085be8e3f18f97cd8ef80b816f9b0574542c"
      sha256 "05d73929dce9b835c3e68c5b376e085be8e3f18f97cd8ef80b816f9b0574542c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/66272aaa7d5193e2bdb8cc511d3fde444ed513816deecea3efa6915b3bfe073e"
      sha256 "66272aaa7d5193e2bdb8cc511d3fde444ed513816deecea3efa6915b3bfe073e"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/d814f6dd0b781d1ca4457dffed0af4c5ca5884fc7b7a5cb438a015362624d4da"
      sha256 "d814f6dd0b781d1ca4457dffed0af4c5ca5884fc7b7a5cb438a015362624d4da"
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
