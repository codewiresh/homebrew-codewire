# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.43"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/022fabe7c62cbf54363b68f262b0c8a809c3c398f39d41c075c011404898e3e8"
      sha256 "022fabe7c62cbf54363b68f262b0c8a809c3c398f39d41c075c011404898e3e8"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/c515ab4d7f639b554b76490c3759685b7c703225ac3102d17d36e9d7edc153b3"
      sha256 "c515ab4d7f639b554b76490c3759685b7c703225ac3102d17d36e9d7edc153b3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/fd872f8615dc62dbab42a461361887f58fdf3e8cb8e295a260141b389b6acad7"
      sha256 "fd872f8615dc62dbab42a461361887f58fdf3e8cb8e295a260141b389b6acad7"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/81b3b93c9b935ff9861f25d60925cab9c8b7fa26ce9185c68c5958cbe6b5945d"
      sha256 "81b3b93c9b935ff9861f25d60925cab9c8b7fa26ce9185c68c5958cbe6b5945d"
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
