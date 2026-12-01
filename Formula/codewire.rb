# Homebrew formula for the Codewire CLI (cw).
#
# Each platform downloads the exact release blob that install.sh uses, by its
# sha256 from the release's SHA256SUMS on releases.codewire.sh.
class Codewire < Formula
  desc "Run coding agents in cloud and local sandboxes"
  homepage "https://codewire.sh"
  version "0.4.45"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/fe8b12842c20baaec6dd958c833bdd200017e8b3cebc1d3baebb0b525ed0970a"
      sha256 "fe8b12842c20baaec6dd958c833bdd200017e8b3cebc1d3baebb0b525ed0970a"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/c83ad53967ab2abfa6ddee0a1d9a17bbe1ea7d3532c1667b3dcf031585526337"
      sha256 "c83ad53967ab2abfa6ddee0a1d9a17bbe1ea7d3532c1667b3dcf031585526337"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/398a66c9c1777f93eceb59f1d029dc10dd0c5101733542b81701b054907d6b08"
      sha256 "398a66c9c1777f93eceb59f1d029dc10dd0c5101733542b81701b054907d6b08"
    else
      url "https://releases.codewire.sh/cw/v1/blobs/sha256/8f57d7a0fde649c4cd4b372329ad979fc1da479b3ce4ee1919bf5fd994b8ec4f"
      sha256 "8f57d7a0fde649c4cd4b372329ad979fc1da479b3ce4ee1919bf5fd994b8ec4f"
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
