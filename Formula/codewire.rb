# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.104"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/d6a1e79f62e381ec524ec34e906a4b885dfcae9b58baf3df667e6896d455fe52"
      sha256 "d6a1e79f62e381ec524ec34e906a4b885dfcae9b58baf3df667e6896d455fe52"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/1128a5274d900f2e47f869d4422b1a6102db618d685b6dfee182ec1cbf60f94b"
      sha256 "1128a5274d900f2e47f869d4422b1a6102db618d685b6dfee182ec1cbf60f94b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/d34e0b0983f5275f4697acad800b219642c6458bb27faa413000a6edfda42771"
      sha256 "d34e0b0983f5275f4697acad800b219642c6458bb27faa413000a6edfda42771"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/d25b9ad35d20f4f1ec019f304b576351f478476c865790901d8500200d534640"
      sha256 "d25b9ad35d20f4f1ec019f304b576351f478476c865790901d8500200d534640"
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
