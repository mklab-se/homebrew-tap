class Krymp < Formula
  desc "Convert, scale down and shrink images (PNG, JPG, HEIC)"
  homepage "https://github.com/mklab-se/krymp"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mklab-se/krymp/releases/download/v#{version}/krymp-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "6b42c2b78fd7c7acdbfed345aa1c8909169f61b8d1acfbded5b277f5c78b759d"
    else
      url "https://github.com/mklab-se/krymp/releases/download/v#{version}/krymp-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "c400b8f74ef5c3eb990e612863c608f5c2c6d4cb16884cd1c52faf4563e4797b"
    end
  end

  on_linux do
    url "https://github.com/mklab-se/krymp/releases/download/v#{version}/krymp-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "84509a6d0dead2b14ac20a6630fac71aac68e782572b6b5fd2c68dda8aaf3389"
  end

  def install
    bin.install "krymp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/krymp --version")
  end
end
