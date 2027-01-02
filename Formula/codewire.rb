# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.149"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/f960840b9da75d62916ac1abad420ab185ed55815742d78d397a4f18eccef411"
      sha256 "f960840b9da75d62916ac1abad420ab185ed55815742d78d397a4f18eccef411"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/5ebc3085d490ddd831a400dec751af2226aa4cd7b164513944b431eede2add7b"
      sha256 "5ebc3085d490ddd831a400dec751af2226aa4cd7b164513944b431eede2add7b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/e1229ad82d92b0780bf984c491c53a1c70546a67bae2761a127b4035342e03df"
      sha256 "e1229ad82d92b0780bf984c491c53a1c70546a67bae2761a127b4035342e03df"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/e20f64b81b65dddc547e8ce618c762a80dc57bbe933b654b6a1f58c799d075ae"
      sha256 "e20f64b81b65dddc547e8ce618c762a80dc57bbe933b654b6a1f58c799d075ae"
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
