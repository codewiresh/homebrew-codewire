# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.89"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/cf9f961271cc35ea27c50a325cb92ed1ff846e34cffb70db6a3542323508a22c"
      sha256 "cf9f961271cc35ea27c50a325cb92ed1ff846e34cffb70db6a3542323508a22c"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/484e9192c5a43a6db19d7062972f87b45655bb72f07be6cd74d8eda1ac308d4d"
      sha256 "484e9192c5a43a6db19d7062972f87b45655bb72f07be6cd74d8eda1ac308d4d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/01a562b5ab0846d9fb923cc5ad9360a2a36429786caa6a8645aa60acee065404"
      sha256 "01a562b5ab0846d9fb923cc5ad9360a2a36429786caa6a8645aa60acee065404"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/58916a80dcf3ed1dbec1bc720dd16b7537739ce7789cbaa08a0695cedfe8940a"
      sha256 "58916a80dcf3ed1dbec1bc720dd16b7537739ce7789cbaa08a0695cedfe8940a"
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
