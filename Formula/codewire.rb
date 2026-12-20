# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.102"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/303284726eba97a7fce9dd65d1303afa9564cc0d7c7bada6b38ea553144e0232"
      sha256 "303284726eba97a7fce9dd65d1303afa9564cc0d7c7bada6b38ea553144e0232"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/0df03ec5c8e50233b81a852a0a555207e75c08be073237a8794e4e7951b72a0b"
      sha256 "0df03ec5c8e50233b81a852a0a555207e75c08be073237a8794e4e7951b72a0b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/3de869d7f03f945b5302eba3234d1b434b20b6e68f9ab7f91e5dff518c73a839"
      sha256 "3de869d7f03f945b5302eba3234d1b434b20b6e68f9ab7f91e5dff518c73a839"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/421ba6abd9eddf422fe49453d9a5c027b530dacd6ab2bc9d5ed6dca3a7b19aa2"
      sha256 "421ba6abd9eddf422fe49453d9a5c027b530dacd6ab2bc9d5ed6dca3a7b19aa2"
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
