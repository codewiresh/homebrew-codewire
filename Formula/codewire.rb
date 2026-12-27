# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.132"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/f6230a90d5790e936aeca189d3d45c42b5dacd9f77bda5c130404609fa70cfb4"
      sha256 "f6230a90d5790e936aeca189d3d45c42b5dacd9f77bda5c130404609fa70cfb4"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/2377d19147281373c1d8f88b02d55e99f70a6daceb66335ddce8dd882975bde5"
      sha256 "2377d19147281373c1d8f88b02d55e99f70a6daceb66335ddce8dd882975bde5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/a11caa42d8ef1d97fa47718d3ea5464722df6f70ec60e1c4fdeca97434d4e151"
      sha256 "a11caa42d8ef1d97fa47718d3ea5464722df6f70ec60e1c4fdeca97434d4e151"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/8092cf712ac8aba6bfd595c24528a636fed8aa0bcbb1f9945a3b7f2bd3dc8f23"
      sha256 "8092cf712ac8aba6bfd595c24528a636fed8aa0bcbb1f9945a3b7f2bd3dc8f23"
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
