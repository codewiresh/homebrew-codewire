# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.129"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/1f08e7d60bf6217fc32f05049088e2e1becd8c0b8f33c2c79b614c962486c268"
      sha256 "1f08e7d60bf6217fc32f05049088e2e1becd8c0b8f33c2c79b614c962486c268"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/33cce16d199a620d7344cd2f3a668719f507a75dc9c08e3727168f438fb0c9d1"
      sha256 "33cce16d199a620d7344cd2f3a668719f507a75dc9c08e3727168f438fb0c9d1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/9c4e95260b13292f082aca21bd4d65a77e465f1b35ee1c23297a087bcd839a26"
      sha256 "9c4e95260b13292f082aca21bd4d65a77e465f1b35ee1c23297a087bcd839a26"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/fcef010fdbd242d73ef1b92add575ac12f1f3dc78152df0c8cccf81fad2bbbaa"
      sha256 "fcef010fdbd242d73ef1b92add575ac12f1f3dc78152df0c8cccf81fad2bbbaa"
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
