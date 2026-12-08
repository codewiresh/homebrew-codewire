# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.63"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/e664ff8465509bf212f09f3d0a183bf39dec514cd36c124506030d76766caacd"
      sha256 "e664ff8465509bf212f09f3d0a183bf39dec514cd36c124506030d76766caacd"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/f0d0a2675571a6be5991db570a67175b5d633589ed5e11e4b63eb8f20f30e6ce"
      sha256 "f0d0a2675571a6be5991db570a67175b5d633589ed5e11e4b63eb8f20f30e6ce"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/6c24f814ce670b749a428dcfb8670ed085eb66b8439c44543365f6dc80faaa28"
      sha256 "6c24f814ce670b749a428dcfb8670ed085eb66b8439c44543365f6dc80faaa28"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/597b9d61a76984c87df2e549cb08f621b97027c054e813688d85f1767a9590cc"
      sha256 "597b9d61a76984c87df2e549cb08f621b97027c054e813688d85f1767a9590cc"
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
