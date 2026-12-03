# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.51"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/f2f02f7f3430ff3cbcd9fb3e7a9a0d2d2408645213dfce3f296427bf1448383f"
      sha256 "f2f02f7f3430ff3cbcd9fb3e7a9a0d2d2408645213dfce3f296427bf1448383f"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/32db9d3cfa072df268d42f1bf4b7911c141a249be535e53ed324983ccd26e37d"
      sha256 "32db9d3cfa072df268d42f1bf4b7911c141a249be535e53ed324983ccd26e37d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/3c1303f62d6889bbff727b35e2ae2b973403ef269e7c72d842c8fef8d435cc94"
      sha256 "3c1303f62d6889bbff727b35e2ae2b973403ef269e7c72d842c8fef8d435cc94"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/2212426a6ab02aca4360244f8e9417058d97aa90db466ab85ef75c345982fc90"
      sha256 "2212426a6ab02aca4360244f8e9417058d97aa90db466ab85ef75c345982fc90"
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
