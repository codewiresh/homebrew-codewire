# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.66"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/7774c7207be39b6373ff8037f649d19e2a034ebc2147d79142b40d830b19db9a"
      sha256 "7774c7207be39b6373ff8037f649d19e2a034ebc2147d79142b40d830b19db9a"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/61a3b58f8f97a1e43af549b6a99086dd44d37170892d33f9fd467b300ba183ef"
      sha256 "61a3b58f8f97a1e43af549b6a99086dd44d37170892d33f9fd467b300ba183ef"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/423a3d01f5b043ed70222b3c71f9a0af50c7056fa72ab597b004d6d59d396216"
      sha256 "423a3d01f5b043ed70222b3c71f9a0af50c7056fa72ab597b004d6d59d396216"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/a3fafd9e1f4b27099055b0471f225f07a9c70c3d87ea69274f7798037bf8561b"
      sha256 "a3fafd9e1f4b27099055b0471f225f07a9c70c3d87ea69274f7798037bf8561b"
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
