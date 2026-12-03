# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.53"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/d2c136bb240a435b89205f99f656a23b7b675d37712b7e1b17c342bf562e6184"
      sha256 "d2c136bb240a435b89205f99f656a23b7b675d37712b7e1b17c342bf562e6184"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/5ea1465fb4a155192b337537dc5ab27da586771c1bf6501863d7b4c53f340acc"
      sha256 "5ea1465fb4a155192b337537dc5ab27da586771c1bf6501863d7b4c53f340acc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/c0438a114940229c6dbabd1e86f342401ac7bb5d7658abe75b5d0ea3fd18c54f"
      sha256 "c0438a114940229c6dbabd1e86f342401ac7bb5d7658abe75b5d0ea3fd18c54f"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/365d4b372b996cf6fa3faa61a20680ed2f1376cbdf57ca370212db9ce14a25cb"
      sha256 "365d4b372b996cf6fa3faa61a20680ed2f1376cbdf57ca370212db9ce14a25cb"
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
