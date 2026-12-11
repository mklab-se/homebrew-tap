class Krymp < Formula
  desc "Convert, scale down and shrink images (PNG, JPG, HEIC)"
  homepage "https://github.com/mklab-se/krymp"
  version "0.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mklab-se/krymp/releases/download/v#{version}/krymp-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "eb998d22a76c670a4c0021256617f9bc795de11e679eee429a6a85c7c1d78fd1"
    else
      url "https://github.com/mklab-se/krymp/releases/download/v#{version}/krymp-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "60ff11352e958f4d41805c5619923cb46a5c39527eefe5a66c35dce47baf9cad"
    end
  end

  on_linux do
    url "https://github.com/mklab-se/krymp/releases/download/v#{version}/krymp-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "7be7780b2a8ee2a20bf25c13a3ae0a4198198037635dcbfe1149000164421c10"
  end

  def install
    bin.install "krymp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/krymp --version")
  end
end
