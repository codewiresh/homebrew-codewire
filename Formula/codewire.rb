# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.128"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/0e987dd8c82ad156f6f0477e38507c8a427699af1d34459e42e7362d71f6ef0b"
      sha256 "0e987dd8c82ad156f6f0477e38507c8a427699af1d34459e42e7362d71f6ef0b"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/991d5a647a775de1295c38f748cbc3fdfb43de80b4f33f27af4c75a112f9de11"
      sha256 "991d5a647a775de1295c38f748cbc3fdfb43de80b4f33f27af4c75a112f9de11"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/1b7eb61f0a5e23aa4c35b51a609cf306b4cd404dcdff6cf18ad3758b0d294f74"
      sha256 "1b7eb61f0a5e23aa4c35b51a609cf306b4cd404dcdff6cf18ad3758b0d294f74"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/b6d1ab2593e32ea61c12ea500fb1808f4e501088354ac453d1f7abcfdee6f590"
      sha256 "b6d1ab2593e32ea61c12ea500fb1808f4e501088354ac453d1f7abcfdee6f590"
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
