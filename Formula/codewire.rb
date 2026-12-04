# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.54"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/38a3da1de485229ba10d6e4657c1011d9c1cfd90b7a0e79f6ae498ecbc85f03b"
      sha256 "38a3da1de485229ba10d6e4657c1011d9c1cfd90b7a0e79f6ae498ecbc85f03b"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/711e5457f443600e72f5517c1a2e5275d70595305a30449e37402b549a2bb9cc"
      sha256 "711e5457f443600e72f5517c1a2e5275d70595305a30449e37402b549a2bb9cc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/5dcc793de712228711eb9bd259ab42e1d7d88194778722623e5aa6090dfb5f38"
      sha256 "5dcc793de712228711eb9bd259ab42e1d7d88194778722623e5aa6090dfb5f38"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/17dfda841686a8302af9167673ea9c5351a174bf274511899f1c9a0858f5288a"
      sha256 "17dfda841686a8302af9167673ea9c5351a174bf274511899f1c9a0858f5288a"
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
