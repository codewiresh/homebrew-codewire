# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.113"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/0509304e4e2001e6bc1dfcc0bfa2ed012b93810b45afa006f5655edf19d916e1"
      sha256 "0509304e4e2001e6bc1dfcc0bfa2ed012b93810b45afa006f5655edf19d916e1"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/5436b7217f3f87968830157e9c527987eee12ec4f3dc9eb1ed0a2b6187677b11"
      sha256 "5436b7217f3f87968830157e9c527987eee12ec4f3dc9eb1ed0a2b6187677b11"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/83b6a9ad4bd6ea4699c647abebd8a974966ba31fcfaaab5cd2c3010fed017c55"
      sha256 "83b6a9ad4bd6ea4699c647abebd8a974966ba31fcfaaab5cd2c3010fed017c55"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/3287ea3f0807ffe21ef59cf06f9a60c80523dacee786bd04bdafffa5e4227f15"
      sha256 "3287ea3f0807ffe21ef59cf06f9a60c80523dacee786bd04bdafffa5e4227f15"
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
