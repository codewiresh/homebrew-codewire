# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.57"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/711465c2e18f6f7e7e1307ff2437a78544ba68dde83c844c4465f5a5fa6942eb"
      sha256 "711465c2e18f6f7e7e1307ff2437a78544ba68dde83c844c4465f5a5fa6942eb"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/e2517ac569c2cd540b6bdd6a999a5258ccdfc8495dec4af280d4786a7e3e6301"
      sha256 "e2517ac569c2cd540b6bdd6a999a5258ccdfc8495dec4af280d4786a7e3e6301"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/13b73af51393f51402a8d28f98212fae3312d5f1565800c2085c10bae2f9faf5"
      sha256 "13b73af51393f51402a8d28f98212fae3312d5f1565800c2085c10bae2f9faf5"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/1f3642af29e53d4488704909d98768defed53d578f8b8d392c9aa86b236d1e68"
      sha256 "1f3642af29e53d4488704909d98768defed53d578f8b8d392c9aa86b236d1e68"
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
