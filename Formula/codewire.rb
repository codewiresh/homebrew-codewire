# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.42"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/4b95c18343e1f42eca2bda7521be51a5a2b0d8c1d819efbee4a6ec8715fefd96"
      sha256 "4b95c18343e1f42eca2bda7521be51a5a2b0d8c1d819efbee4a6ec8715fefd96"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/b9de2bbca84dde2b72551cc4f7b4ff22b5fe00e2aad92990f13acefb02b892f0"
      sha256 "b9de2bbca84dde2b72551cc4f7b4ff22b5fe00e2aad92990f13acefb02b892f0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/fe81129b1bb99f50be67534a4b2331bfee441142d49f11584de488af8be3e35f"
      sha256 "fe81129b1bb99f50be67534a4b2331bfee441142d49f11584de488af8be3e35f"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/f77376124b911777aeabede2ef470e2d7792fa8a943965db4cd1d58bb9e6c792"
      sha256 "f77376124b911777aeabede2ef470e2d7792fa8a943965db4cd1d58bb9e6c792"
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
