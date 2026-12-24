# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.120"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/da0c6735d96a2374eefea81b2a785f9fc0e94200ce87aefe4b5541ece338f524"
      sha256 "da0c6735d96a2374eefea81b2a785f9fc0e94200ce87aefe4b5541ece338f524"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/1dc33339f85c1db64dfefd33e6e560b97d8195d027f3475f5a5093aa2276ff14"
      sha256 "1dc33339f85c1db64dfefd33e6e560b97d8195d027f3475f5a5093aa2276ff14"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/9cbaa4f9bacd24515c3df1bbc55f7cc53665187f853fd124cb7177d12e48707a"
      sha256 "9cbaa4f9bacd24515c3df1bbc55f7cc53665187f853fd124cb7177d12e48707a"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/6f9dad0b9ea560bfb39e999af6883072bf4439d5cded78cb68122be739a27c98"
      sha256 "6f9dad0b9ea560bfb39e999af6883072bf4439d5cded78cb68122be739a27c98"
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
