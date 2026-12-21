# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.106"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/1e937f9efb421abd362eb5e5af6f2aece340cf401a9511409c949bc3b2237afe"
      sha256 "1e937f9efb421abd362eb5e5af6f2aece340cf401a9511409c949bc3b2237afe"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/820e1dbdbac5d9cb23e0b1c50754d15f7b0c1847edb766a543218e8016ee29c8"
      sha256 "820e1dbdbac5d9cb23e0b1c50754d15f7b0c1847edb766a543218e8016ee29c8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/86a96e348b4434d8082e898f517102480d57d8b553715f4cce1e8564b5f7dcf0"
      sha256 "86a96e348b4434d8082e898f517102480d57d8b553715f4cce1e8564b5f7dcf0"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/e2fd5f2203c436c9261e331f4fec3704d25691f41b756052485d3648758ab1d5"
      sha256 "e2fd5f2203c436c9261e331f4fec3704d25691f41b756052485d3648758ab1d5"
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
