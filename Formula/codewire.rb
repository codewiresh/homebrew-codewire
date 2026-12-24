# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.119"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/5fe734eace0eabd4049d0111bcff777cc7591c21792fc13e5ebdacd52f5b02cc"
      sha256 "5fe734eace0eabd4049d0111bcff777cc7591c21792fc13e5ebdacd52f5b02cc"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/d62faf838f839df5e859540331385e74af51a741989739c0f6993563b4c4dfb0"
      sha256 "d62faf838f839df5e859540331385e74af51a741989739c0f6993563b4c4dfb0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/5e74fbef1409bfec177d63a3961ebe806d1c71ec124ce4391f9f636791cb6d62"
      sha256 "5e74fbef1409bfec177d63a3961ebe806d1c71ec124ce4391f9f636791cb6d62"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/54d5bafba0e70c5e673bc851cf6073373402ea0b7443cdab92d9f1def88cb44f"
      sha256 "54d5bafba0e70c5e673bc851cf6073373402ea0b7443cdab92d9f1def88cb44f"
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
