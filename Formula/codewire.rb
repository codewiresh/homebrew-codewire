# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.115"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/b42c447d13efcd23b8d85aa230c73e0cc8090453bceed69033f773740cfc0478"
      sha256 "b42c447d13efcd23b8d85aa230c73e0cc8090453bceed69033f773740cfc0478"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/2ddfc2eb90d0404517d2f68239e9d0d1540e4b3f8d832817c256b5b232815c0e"
      sha256 "2ddfc2eb90d0404517d2f68239e9d0d1540e4b3f8d832817c256b5b232815c0e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/535aa4e921a7dee9e38db818ba0b0f05e86d32154aa9d1b6566640d7f6145cba"
      sha256 "535aa4e921a7dee9e38db818ba0b0f05e86d32154aa9d1b6566640d7f6145cba"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/ccbbeaa78846f6c2f728a36eecbf0687876319c051319f66c36fe26581a68377"
      sha256 "ccbbeaa78846f6c2f728a36eecbf0687876319c051319f66c36fe26581a68377"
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
