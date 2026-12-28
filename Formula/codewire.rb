# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.133"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/6f11561436006bcfeab19c9216bb781857a5422c326eaa2ec7f16c07f8d55af6"
      sha256 "6f11561436006bcfeab19c9216bb781857a5422c326eaa2ec7f16c07f8d55af6"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/1bf842ed8a116360a23ae7da9557f3518971bd437b5dda45e3ad1f0bed22de10"
      sha256 "1bf842ed8a116360a23ae7da9557f3518971bd437b5dda45e3ad1f0bed22de10"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/9acf9a1ce12f5865fc2097d2f21579cca388b6097667f1ddbf026d93ef65fbb7"
      sha256 "9acf9a1ce12f5865fc2097d2f21579cca388b6097667f1ddbf026d93ef65fbb7"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/8e6276151244bfbfe81c5aed9faf7be29f8dab973c745480bd8b5f69080b8c2e"
      sha256 "8e6276151244bfbfe81c5aed9faf7be29f8dab973c745480bd8b5f69080b8c2e"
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
