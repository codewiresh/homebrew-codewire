# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.86"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/80b3bd280fb1b281e922b0601bd26e6a0a000f6c97cec46970754ea3a39e0531"
      sha256 "80b3bd280fb1b281e922b0601bd26e6a0a000f6c97cec46970754ea3a39e0531"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/28bc333c2741a9e9b69681748596292f7ef0c9cdf6d2771732b4b872d95278fb"
      sha256 "28bc333c2741a9e9b69681748596292f7ef0c9cdf6d2771732b4b872d95278fb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/1a418ee2954c5ec6820f3486dd9d77f16865e17ba6f44c4b3105fed0a81e2837"
      sha256 "1a418ee2954c5ec6820f3486dd9d77f16865e17ba6f44c4b3105fed0a81e2837"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/3eae8328e6a571e6d75bb276816227a30b540dd7c2b4dc687891cbe104fe3ace"
      sha256 "3eae8328e6a571e6d75bb276816227a30b540dd7c2b4dc687891cbe104fe3ace"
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
