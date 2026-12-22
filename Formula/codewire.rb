# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.112"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/ce2be5a14d5ebcc86c9af1840d92eb9b9db55207e1c972687935bb456750c919"
      sha256 "ce2be5a14d5ebcc86c9af1840d92eb9b9db55207e1c972687935bb456750c919"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/e9a05ddcf0de47d0361e11f41b08d80cf03dfe77b522b6cd4695b6002c67d118"
      sha256 "e9a05ddcf0de47d0361e11f41b08d80cf03dfe77b522b6cd4695b6002c67d118"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/6e464e5d0f0a5d0417d309c95eeb0ac737e9eed79e40adae6b845780f79fe89d"
      sha256 "6e464e5d0f0a5d0417d309c95eeb0ac737e9eed79e40adae6b845780f79fe89d"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/863ea90dc0c8172fc94e73fe701ee7a867a14a6f3bb9910cbb4d28a2eb4ff8c0"
      sha256 "863ea90dc0c8172fc94e73fe701ee7a867a14a6f3bb9910cbb4d28a2eb4ff8c0"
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
