# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.91"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/7677a45a84852dacf4ae3444dabf3d3f44e7f3d038b99652d3effebb8898b2ad"
      sha256 "7677a45a84852dacf4ae3444dabf3d3f44e7f3d038b99652d3effebb8898b2ad"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/abd32727ae9dd4e658c36fca7bee5d1b0d9f980a477c8ad4bc8bdad3f2166f58"
      sha256 "abd32727ae9dd4e658c36fca7bee5d1b0d9f980a477c8ad4bc8bdad3f2166f58"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/46d24a0b5c8e82e81090f6a5d3ec2e46f25caf3a7733401143bb3f529af318fb"
      sha256 "46d24a0b5c8e82e81090f6a5d3ec2e46f25caf3a7733401143bb3f529af318fb"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/619fff01bd78696d98450d052f8ebf0dfe7914bacc540b894c4acb0193ee2ac0"
      sha256 "619fff01bd78696d98450d052f8ebf0dfe7914bacc540b894c4acb0193ee2ac0"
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
