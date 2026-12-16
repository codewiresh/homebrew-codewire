# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.90"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/0d87d294f50ccb91268835bb4b9f3059d2b7c78218fe04fe70e7e5e4c0e029c0"
      sha256 "0d87d294f50ccb91268835bb4b9f3059d2b7c78218fe04fe70e7e5e4c0e029c0"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/c6591088e52004ca90279469676a30f86d2c831fbe5cd409f9d1ac01590413a6"
      sha256 "c6591088e52004ca90279469676a30f86d2c831fbe5cd409f9d1ac01590413a6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/f022335d84a6bb13b759af7b3bcdfa3b442c88447b0adea6ca4d8c67aebd5762"
      sha256 "f022335d84a6bb13b759af7b3bcdfa3b442c88447b0adea6ca4d8c67aebd5762"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/3c153ee6995fb68a1fb43b25b6ae53e4c798d11ead84b89d434729958e200c14"
      sha256 "3c153ee6995fb68a1fb43b25b6ae53e4c798d11ead84b89d434729958e200c14"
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
