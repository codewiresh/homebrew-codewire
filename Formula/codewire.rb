# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.79"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/4008080a892976f74b0e889f17da5aff3a303fe9422baa5259097c9f27f672d8"
      sha256 "4008080a892976f74b0e889f17da5aff3a303fe9422baa5259097c9f27f672d8"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/691c139383e7a686fdf12e9b94cc48a4a774a76b885f16d72583c2619938860a"
      sha256 "691c139383e7a686fdf12e9b94cc48a4a774a76b885f16d72583c2619938860a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/03a12f2659c207df7529525c67d5744e5ec8b53937b859e91a21c39bf303b357"
      sha256 "03a12f2659c207df7529525c67d5744e5ec8b53937b859e91a21c39bf303b357"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/f3ee61db1b94bafac7dbd4a56e62cf414c088a5f16a39d58963ea87c355951a2"
      sha256 "f3ee61db1b94bafac7dbd4a56e62cf414c088a5f16a39d58963ea87c355951a2"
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
