# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.138"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/66f8645c414a53fca943790912386f0c46d218805d8a6dee58105de16d2f8e67"
      sha256 "66f8645c414a53fca943790912386f0c46d218805d8a6dee58105de16d2f8e67"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/08f0133a3eeb2241bc85f93160ffd4404eca057de4fb8fb67336d8c892003be6"
      sha256 "08f0133a3eeb2241bc85f93160ffd4404eca057de4fb8fb67336d8c892003be6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/679000000ded7ba1eebf85f10ac539aedc1a033ef84d4c83fe9b78583a8f911d"
      sha256 "679000000ded7ba1eebf85f10ac539aedc1a033ef84d4c83fe9b78583a8f911d"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/9323ba5d7559b8fedabd1a11b65fd9a91fdc7ad563dd5f8932591245dc167d4a"
      sha256 "9323ba5d7559b8fedabd1a11b65fd9a91fdc7ad563dd5f8932591245dc167d4a"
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
