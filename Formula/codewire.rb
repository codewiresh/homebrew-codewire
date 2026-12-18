# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.96"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/ad30ab7ad78b9c1bfd52afb0db7654aa4469f4cf3e6be1ec0649a629279163fd"
      sha256 "ad30ab7ad78b9c1bfd52afb0db7654aa4469f4cf3e6be1ec0649a629279163fd"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/96b6575a3f1eb9435c6cd02d041d2dca60a7082a21444dd39bf6ac437fa2537c"
      sha256 "96b6575a3f1eb9435c6cd02d041d2dca60a7082a21444dd39bf6ac437fa2537c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/c920654f3239cfc2f0fd10c07ae2dbf33359277a3e22d2348de704edd2edb07b"
      sha256 "c920654f3239cfc2f0fd10c07ae2dbf33359277a3e22d2348de704edd2edb07b"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/f73e91aef78f36279dd256e2d1868260fb458d6d6ebe10ea19041f44836b5f7d"
      sha256 "f73e91aef78f36279dd256e2d1868260fb458d6d6ebe10ea19041f44836b5f7d"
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
