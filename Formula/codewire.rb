# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.130"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/572afe4062a5cd0944d516c5d3255883da67816333dea12cca6433248f9607ba"
      sha256 "572afe4062a5cd0944d516c5d3255883da67816333dea12cca6433248f9607ba"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/44d3bcddb0610a3131914be263f17a30c6ad1f756ffabf2d86d57c193cfb5af9"
      sha256 "44d3bcddb0610a3131914be263f17a30c6ad1f756ffabf2d86d57c193cfb5af9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/697aec28216f627e65a1c966b2314e14e9c6c3cef73bc68ca7f5a3c2d80a5270"
      sha256 "697aec28216f627e65a1c966b2314e14e9c6c3cef73bc68ca7f5a3c2d80a5270"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/f3cf4d745dee315801a03db871912c42bbd0ecb082d4154f3b7e9f51cdcc4a46"
      sha256 "f3cf4d745dee315801a03db871912c42bbd0ecb082d4154f3b7e9f51cdcc4a46"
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
