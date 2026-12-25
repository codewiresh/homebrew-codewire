# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.123"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/938c63bb83ae0f45d875eab00a98cb6b823a848613f8afe6c0b3ffa11e77d014"
      sha256 "938c63bb83ae0f45d875eab00a98cb6b823a848613f8afe6c0b3ffa11e77d014"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/f3a3f60fbeae1487f351bbfe0b872527ccbd727f9d680f0703c812bb1339fbe3"
      sha256 "f3a3f60fbeae1487f351bbfe0b872527ccbd727f9d680f0703c812bb1339fbe3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/cb407e4c766161d475591a35f265eace688451c2e7c341a54730288b7747a2fc"
      sha256 "cb407e4c766161d475591a35f265eace688451c2e7c341a54730288b7747a2fc"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/da1ba46c1542994c5756e86cc120c03882b0b87f2e0caf32b838d5b73dd947b2"
      sha256 "da1ba46c1542994c5756e86cc120c03882b0b87f2e0caf32b838d5b73dd947b2"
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
