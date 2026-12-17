# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.95"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/0541e49c171dbf5acd3755593d190f13bce073700d8b1114406a9c9a3fea1cc2"
      sha256 "0541e49c171dbf5acd3755593d190f13bce073700d8b1114406a9c9a3fea1cc2"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/10741a74aa4eeb13ea0803a16ab2cc7b9b61ca510dab6f226d71aa4eed0b64d7"
      sha256 "10741a74aa4eeb13ea0803a16ab2cc7b9b61ca510dab6f226d71aa4eed0b64d7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/195118ea77bdcb6f26a4dfbcb7c45c227e073534b79f2adbddcf703f83cb3152"
      sha256 "195118ea77bdcb6f26a4dfbcb7c45c227e073534b79f2adbddcf703f83cb3152"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/6b226652ca27de4026349ddb3fa78b5b06fd32bbf44a0f192c95226e63b0aae0"
      sha256 "6b226652ca27de4026349ddb3fa78b5b06fd32bbf44a0f192c95226e63b0aae0"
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
