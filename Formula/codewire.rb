# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.49"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/2c30c4d64cf7957d7837726402a03e7442dd26004d1e8e047002e33bf9ae56a6"
      sha256 "2c30c4d64cf7957d7837726402a03e7442dd26004d1e8e047002e33bf9ae56a6"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/d6a54abb2164509283c8f5d74d8be1fcbc418f34f8c3bfc5327590097f4b7b80"
      sha256 "d6a54abb2164509283c8f5d74d8be1fcbc418f34f8c3bfc5327590097f4b7b80"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/b87f177470ecdadd696c14452c30c303538f4e8608565c77a89728ef0468b8a7"
      sha256 "b87f177470ecdadd696c14452c30c303538f4e8608565c77a89728ef0468b8a7"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/8f52c641bbbdaa2dcdd64e2cf3d65da2cee67fecead3d8a528fc905f65ec2624"
      sha256 "8f52c641bbbdaa2dcdd64e2cf3d65da2cee67fecead3d8a528fc905f65ec2624"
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
