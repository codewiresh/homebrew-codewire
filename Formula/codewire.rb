# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.114"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/6da358de7c121fd59869d0877b96828707064f358266826cb6b4c31775b57297"
      sha256 "6da358de7c121fd59869d0877b96828707064f358266826cb6b4c31775b57297"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/9b5d5eef2650a77539c387eafedc02dd8c26003e64b6a34f4a4465079cdf733e"
      sha256 "9b5d5eef2650a77539c387eafedc02dd8c26003e64b6a34f4a4465079cdf733e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/04e744cb7d5473fbfb3222f7a46620b9fa4d1bbe7e41ed14e4b77dc206ddcde4"
      sha256 "04e744cb7d5473fbfb3222f7a46620b9fa4d1bbe7e41ed14e4b77dc206ddcde4"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/2fd8237597a64343ff70db3b10d29cada0fe1958883f2f33549d07c9fadf2241"
      sha256 "2fd8237597a64343ff70db3b10d29cada0fe1958883f2f33549d07c9fadf2241"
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
