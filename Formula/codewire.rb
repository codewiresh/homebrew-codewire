# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.67"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/8da065a86ace3692b0689888f846adf4b462b9b208c0d54163ad2fb0fb8d589c"
      sha256 "8da065a86ace3692b0689888f846adf4b462b9b208c0d54163ad2fb0fb8d589c"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/cb0441299a43a2a3ee0d980349787cea2cab4a075365b455fabda4a909c1d23a"
      sha256 "cb0441299a43a2a3ee0d980349787cea2cab4a075365b455fabda4a909c1d23a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/5d521f961dac8158a64969417db9d94d6e5ca9f9b6b3beb790d45f712dee498d"
      sha256 "5d521f961dac8158a64969417db9d94d6e5ca9f9b6b3beb790d45f712dee498d"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/3e0553a20e5364ff5cceceaacbb57a28675407787f8898d27a5289b6c61e21d0"
      sha256 "3e0553a20e5364ff5cceceaacbb57a28675407787f8898d27a5289b6c61e21d0"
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
