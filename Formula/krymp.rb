class Krymp < Formula
  desc "Convert, scale down and shrink images (PNG, JPG, HEIC)"
  homepage "https://github.com/mklab-se/krymp"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mklab-se/krymp/releases/download/v#{version}/krymp-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "92036fffbc99735cc5fcb7223e18d66c714fcae56482421b68ee92eb8d612ff5"
    else
      url "https://github.com/mklab-se/krymp/releases/download/v#{version}/krymp-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "51d94d679e316f97f9d054ea1d22741a6eb80e66f59d865eaf7a88ec8306a495"
    end
  end

  on_linux do
    url "https://github.com/mklab-se/krymp/releases/download/v#{version}/krymp-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "2c19e8414758e4c06ce358286e72812f197ab1c2bb1ea7ae0510e25f359661de"
  end

  def install
    bin.install "krymp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/krymp --version")
  end
end
