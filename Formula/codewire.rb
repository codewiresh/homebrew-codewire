# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.97"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/b98d7e2c5cfe5811fa033ca27f71ffe8f974448b82fe7abe663701dfac87fca1"
      sha256 "b98d7e2c5cfe5811fa033ca27f71ffe8f974448b82fe7abe663701dfac87fca1"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/92c79a590a4bbeec18b83b3a48d5a5606bc681b8b31f95544db516f5003c0f01"
      sha256 "92c79a590a4bbeec18b83b3a48d5a5606bc681b8b31f95544db516f5003c0f01"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/07e09003764225024e489826a9ac2699b2a69751196f87b52758e6b6ee13bde9"
      sha256 "07e09003764225024e489826a9ac2699b2a69751196f87b52758e6b6ee13bde9"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/ad80fb46e980ad6ed0b5f24ffb36b116c9b022c5e736c33c1a256cc44701b9e8"
      sha256 "ad80fb46e980ad6ed0b5f24ffb36b116c9b022c5e736c33c1a256cc44701b9e8"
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
