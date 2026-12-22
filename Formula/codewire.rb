# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.110"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/de6e6b7d930a2c656a237400f46953c84f38fec493fe3c2c2d072ecb76c08b53"
      sha256 "de6e6b7d930a2c656a237400f46953c84f38fec493fe3c2c2d072ecb76c08b53"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/a77568690766290055242105eeea3b0b74f815fdf154f12aac4a4594cc23ec7c"
      sha256 "a77568690766290055242105eeea3b0b74f815fdf154f12aac4a4594cc23ec7c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/5a9f30f666beb800941f0d05f8a063322d51dddecab0e3c7b1a168a3ffdeb36d"
      sha256 "5a9f30f666beb800941f0d05f8a063322d51dddecab0e3c7b1a168a3ffdeb36d"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/f35022cd5b6a1dade804f366b4f7bcd773090f2d9253006c2242a0891d979348"
      sha256 "f35022cd5b6a1dade804f366b4f7bcd773090f2d9253006c2242a0891d979348"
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
