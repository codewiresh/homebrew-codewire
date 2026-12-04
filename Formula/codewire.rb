# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.55"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/02023dde9b923bf557047f6911ceab6eb1674ff9c8e35b0718419ae92be499e8"
      sha256 "02023dde9b923bf557047f6911ceab6eb1674ff9c8e35b0718419ae92be499e8"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/819ee78f3dadc00c0a96e61c69ea8b9782ea05a062dea81b675eae699150b35c"
      sha256 "819ee78f3dadc00c0a96e61c69ea8b9782ea05a062dea81b675eae699150b35c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/b8e997f01b904712075cdb1b64527b70663b17a16233a4d6e17c41a4740431c3"
      sha256 "b8e997f01b904712075cdb1b64527b70663b17a16233a4d6e17c41a4740431c3"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/01dbfb39d015df12e710fe5f66ebaa5636357373b17f1f21356cf9206837ae20"
      sha256 "01dbfb39d015df12e710fe5f66ebaa5636357373b17f1f21356cf9206837ae20"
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
