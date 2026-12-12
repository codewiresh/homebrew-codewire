# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.80"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/21d8ff1de71bb74d9f04429191bfd3216afd1b595a3ee3ab5255e687857c1129"
      sha256 "21d8ff1de71bb74d9f04429191bfd3216afd1b595a3ee3ab5255e687857c1129"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/96ce5f3cdca55e73f6169f6c567697c21c9814861ff3dae7d86a92b4c61b425e"
      sha256 "96ce5f3cdca55e73f6169f6c567697c21c9814861ff3dae7d86a92b4c61b425e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/c2690ff645aa1efa5d1b99e38963292f0dae5cd07c33445f5185b1819b96b80d"
      sha256 "c2690ff645aa1efa5d1b99e38963292f0dae5cd07c33445f5185b1819b96b80d"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/b1e0bb42bd4e50222d04ec6d9a9ef2abc054ff48efe6b9dd279ab9914dcfb4f6"
      sha256 "b1e0bb42bd4e50222d04ec6d9a9ef2abc054ff48efe6b9dd279ab9914dcfb4f6"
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
