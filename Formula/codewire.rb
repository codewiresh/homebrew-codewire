# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.44"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/5e3f1b3ff8fba7d2e8c39f88d90bd593bc939a9e2d272444e5ef1218dd7f94f3"
      sha256 "5e3f1b3ff8fba7d2e8c39f88d90bd593bc939a9e2d272444e5ef1218dd7f94f3"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/f056cdfa3009d7f8f4fbe7ec7f848ed4f7559ffe40be9e815aa032c21a8f932d"
      sha256 "f056cdfa3009d7f8f4fbe7ec7f848ed4f7559ffe40be9e815aa032c21a8f932d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/0a798b4a7b5426bfa18eae696cb6d76b88bb423f89e01ee789ac9f70615db457"
      sha256 "0a798b4a7b5426bfa18eae696cb6d76b88bb423f89e01ee789ac9f70615db457"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/d9c01b48d9f3e3e4be1c2433eb23eb40119acf8ba887d508fe19850ab6cd4d73"
      sha256 "d9c01b48d9f3e3e4be1c2433eb23eb40119acf8ba887d508fe19850ab6cd4d73"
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
