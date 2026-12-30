# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.139"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/4511288587b860cd5c52f4be2b52481a90b108dc093c804e77ccd897c8a41c9b"
      sha256 "4511288587b860cd5c52f4be2b52481a90b108dc093c804e77ccd897c8a41c9b"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/58048a6bf2e5941df12c8c3bff9953749c8d6c733036dca658f61fdd758d16e4"
      sha256 "58048a6bf2e5941df12c8c3bff9953749c8d6c733036dca658f61fdd758d16e4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/e77d6157d3c9cd440419bbb458b0136e9c1bae6482aa824b1665202b2cea661f"
      sha256 "e77d6157d3c9cd440419bbb458b0136e9c1bae6482aa824b1665202b2cea661f"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/db50780b9373d4068d080c0688b03798e888050015278207aff43754343ec48a"
      sha256 "db50780b9373d4068d080c0688b03798e888050015278207aff43754343ec48a"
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
