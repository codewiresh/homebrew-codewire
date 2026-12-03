# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.50"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/e37a6a0712ec4a6584eafde5faf2b2127acbc17d44338568f620eafcdad92186"
      sha256 "e37a6a0712ec4a6584eafde5faf2b2127acbc17d44338568f620eafcdad92186"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/1ff417f171bc322f03ecb48c517e0d257b56cbf42e93a39ded695632ee34e8b9"
      sha256 "1ff417f171bc322f03ecb48c517e0d257b56cbf42e93a39ded695632ee34e8b9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/97bf5a4c285beb1152792073e228654bafa37f41c7f39c4fdeb39239b66c1240"
      sha256 "97bf5a4c285beb1152792073e228654bafa37f41c7f39c4fdeb39239b66c1240"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/f3081d197cd5f558e2db3e2ab8edee71c227501ede2651602f6d120b2cd615dd"
      sha256 "f3081d197cd5f558e2db3e2ab8edee71c227501ede2651602f6d120b2cd615dd"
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
