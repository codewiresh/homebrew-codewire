# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.118"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/733a9c3644142f3cede300e8418111c3f13cde7c6b7a909ea5dfb975b5782673"
      sha256 "733a9c3644142f3cede300e8418111c3f13cde7c6b7a909ea5dfb975b5782673"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/c6b31bbe3f61da8ebb43e90b53ed3189f7ad199ec1235bdc8f4f62a3b92bab4f"
      sha256 "c6b31bbe3f61da8ebb43e90b53ed3189f7ad199ec1235bdc8f4f62a3b92bab4f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/ad88bd77ad1e6e98ec292c4b8538d32db69c7c25960b3219306a3d44080859f8"
      sha256 "ad88bd77ad1e6e98ec292c4b8538d32db69c7c25960b3219306a3d44080859f8"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/34c51625a37c80934f1f1f0245f1c63e12a2ec7a86122bb71c053b16b15ccac0"
      sha256 "34c51625a37c80934f1f1f0245f1c63e12a2ec7a86122bb71c053b16b15ccac0"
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
