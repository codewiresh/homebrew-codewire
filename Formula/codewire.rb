# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.84"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/463e6b2a2e776ef9042949fe678cbbd1657f6b53c2ae92e4b22a71c418b89f79"
      sha256 "463e6b2a2e776ef9042949fe678cbbd1657f6b53c2ae92e4b22a71c418b89f79"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/3f8908933ed5a22e837b47f169a537bdcf4912ef28ec5b320fd3d272dccf44ce"
      sha256 "3f8908933ed5a22e837b47f169a537bdcf4912ef28ec5b320fd3d272dccf44ce"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/e926049a3ed1e5ab702cb94c577d9970a716e4e4fd730ea01ed09b51398b4655"
      sha256 "e926049a3ed1e5ab702cb94c577d9970a716e4e4fd730ea01ed09b51398b4655"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/b96448a6a3c5865597969cc75353557edb0212d22ddbac05bb63063917d62f13"
      sha256 "b96448a6a3c5865597969cc75353557edb0212d22ddbac05bb63063917d62f13"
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
