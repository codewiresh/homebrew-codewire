# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.103"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/bf677ce66e198b71222e57fa6e5fbc90f7665ab0e22d7287e1c38ec20d5e9bf5"
      sha256 "bf677ce66e198b71222e57fa6e5fbc90f7665ab0e22d7287e1c38ec20d5e9bf5"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/199b62b45405e667f1cf17a042527906f987d9454521ac346e73622f42f52d64"
      sha256 "199b62b45405e667f1cf17a042527906f987d9454521ac346e73622f42f52d64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/f81b04a580ecd9c23efafe488367f0744ab7e17df6d5942cf058936c45e8cde9"
      sha256 "f81b04a580ecd9c23efafe488367f0744ab7e17df6d5942cf058936c45e8cde9"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/7ec739f1ad8dd2c4b4f7093bc5288464d0dab86ce78ee5e6d74931a978ed1a14"
      sha256 "7ec739f1ad8dd2c4b4f7093bc5288464d0dab86ce78ee5e6d74931a978ed1a14"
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
