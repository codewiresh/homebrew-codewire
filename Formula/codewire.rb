# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.52"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/83788891efaf88fcbbfb78a10bddb84b1acddafcdaf92b40c7035ec75a06619e"
      sha256 "83788891efaf88fcbbfb78a10bddb84b1acddafcdaf92b40c7035ec75a06619e"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/bbee2e3594144ea4f3ddc5a33a02fa43af5fadb94fd8aa185289dc236dcca379"
      sha256 "bbee2e3594144ea4f3ddc5a33a02fa43af5fadb94fd8aa185289dc236dcca379"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/7cae4e3de48201f0a9c216f2d5c28b8128cc6b95c233aabea516e34ec5758e3b"
      sha256 "7cae4e3de48201f0a9c216f2d5c28b8128cc6b95c233aabea516e34ec5758e3b"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/f356dd3f923ffde67f40879ed5706ee2ab43c4cd82ad58f96b42dadf0b5bf4ba"
      sha256 "f356dd3f923ffde67f40879ed5706ee2ab43c4cd82ad58f96b42dadf0b5bf4ba"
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
