# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.93"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/a125e0b7ed56295871822af7ed3c4e173569f6079b5819010194c03a9b50aab0"
      sha256 "a125e0b7ed56295871822af7ed3c4e173569f6079b5819010194c03a9b50aab0"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/5afc623b1f87e297b84afb75aa3f75f45eb8f977c7809da1a378c6e9d0a4a040"
      sha256 "5afc623b1f87e297b84afb75aa3f75f45eb8f977c7809da1a378c6e9d0a4a040"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/7633ca4b8ccdd46e593a955f67303a602ea283d6bfddb53a2c20dc16ca4aa6b4"
      sha256 "7633ca4b8ccdd46e593a955f67303a602ea283d6bfddb53a2c20dc16ca4aa6b4"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/7f7a6f51999fd51de46941ca9b6751974c647d0085a9b88d972e394551d05f8f"
      sha256 "7f7a6f51999fd51de46941ca9b6751974c647d0085a9b88d972e394551d05f8f"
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
