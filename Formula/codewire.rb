# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.127"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/2da6f860cabe9bdf3342f3a90d4aef9b4efd19fc85ad4487ec41e42512b4dd45"
      sha256 "2da6f860cabe9bdf3342f3a90d4aef9b4efd19fc85ad4487ec41e42512b4dd45"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/610f0c7cae64bb169c5786c2f5c97cb7ac8250ff673739c6245a5002e815d53a"
      sha256 "610f0c7cae64bb169c5786c2f5c97cb7ac8250ff673739c6245a5002e815d53a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/39fa668bccb78117c2b9eb564a4a5d71e543b867f2d1c58aa37e755df45b31cc"
      sha256 "39fa668bccb78117c2b9eb564a4a5d71e543b867f2d1c58aa37e755df45b31cc"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/ee598fcaae919412d02716248bf9991eab178191aa8e0cc863e91a6cc56ecc34"
      sha256 "ee598fcaae919412d02716248bf9991eab178191aa8e0cc863e91a6cc56ecc34"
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
