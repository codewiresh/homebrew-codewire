# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.100"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/bea3cb4c808d72a87892c118e453ab7f494607e71f7992861fba3841c2173f57"
      sha256 "bea3cb4c808d72a87892c118e453ab7f494607e71f7992861fba3841c2173f57"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/cc21f2fa000366ad21c298e9aa3d7cb922fcb0efa540259cf57194e380dd13a8"
      sha256 "cc21f2fa000366ad21c298e9aa3d7cb922fcb0efa540259cf57194e380dd13a8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/de35978c902e21fed19cd00ac18f3ec64f76bbdf3621b8b788c93a4b6fb0b929"
      sha256 "de35978c902e21fed19cd00ac18f3ec64f76bbdf3621b8b788c93a4b6fb0b929"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/bf55817ced5c353846ea87f564de65906ee4f7a4492f33bc3e525ba7efbe8d8e"
      sha256 "bf55817ced5c353846ea87f564de65906ee4f7a4492f33bc3e525ba7efbe8d8e"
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
