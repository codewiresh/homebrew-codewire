# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.92"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/e8bcd7dfab775e7fe2b5d898b778ca90c10574f031dd66e93f125cc5dab82a27"
      sha256 "e8bcd7dfab775e7fe2b5d898b778ca90c10574f031dd66e93f125cc5dab82a27"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/05085edeef0d318a18481e1794a07f7dd08799601800a5f9c15966f099d1f21e"
      sha256 "05085edeef0d318a18481e1794a07f7dd08799601800a5f9c15966f099d1f21e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/aabd630ccc38959e3124c2f6d919046e32a816ab7c57dba79dd1faf92d188158"
      sha256 "aabd630ccc38959e3124c2f6d919046e32a816ab7c57dba79dd1faf92d188158"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/4d7617bd481edefc4256e85b82af304f69b35e8bd6cf9f08a5fafdde1093c763"
      sha256 "4d7617bd481edefc4256e85b82af304f69b35e8bd6cf9f08a5fafdde1093c763"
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
