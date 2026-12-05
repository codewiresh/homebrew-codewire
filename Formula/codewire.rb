# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.58"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/eee6ae9706193a964ada767180dcdcd32d9dcbeb9636c6a36e0961531e8f4dde"
      sha256 "eee6ae9706193a964ada767180dcdcd32d9dcbeb9636c6a36e0961531e8f4dde"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/d73fce55ce3551a76445241d469b867eddfe4e5ab163a5ca7cc3a768dc93584c"
      sha256 "d73fce55ce3551a76445241d469b867eddfe4e5ab163a5ca7cc3a768dc93584c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/6ac6e10d53a214299b1a7ab187f406103d0110f8f8fbed90731ab50a3578959e"
      sha256 "6ac6e10d53a214299b1a7ab187f406103d0110f8f8fbed90731ab50a3578959e"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/d1fb6f1d4b9b9a9eef981399886d047a4095641dab263a1d74667c197cc7321c"
      sha256 "d1fb6f1d4b9b9a9eef981399886d047a4095641dab263a1d74667c197cc7321c"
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
