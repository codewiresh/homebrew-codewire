# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.147"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/13b363af6b7e2490be79068d795c370745102d171f7bafc7f34b6145d12456d4"
      sha256 "13b363af6b7e2490be79068d795c370745102d171f7bafc7f34b6145d12456d4"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/6eceb7d835e2daef355125aca9d64ebda6ffe2b472c60c49c312c6919e73a8c1"
      sha256 "6eceb7d835e2daef355125aca9d64ebda6ffe2b472c60c49c312c6919e73a8c1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/7b400642d8f6de951979958631aa1463c85ab10731e31ca3bed9c7ee67990bea"
      sha256 "7b400642d8f6de951979958631aa1463c85ab10731e31ca3bed9c7ee67990bea"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/bfcfaf44869d99ded7aa769be84111f50075a923213251489b802fcde26e8a60"
      sha256 "bfcfaf44869d99ded7aa769be84111f50075a923213251489b802fcde26e8a60"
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
