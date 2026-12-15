class Stafett < Formula
  desc "Shared memory for all your AI harnesses"
  homepage "https://github.com/mklab-se/stafett"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mklab-se/stafett/releases/download/v#{version}/stafett-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "3b0c191df7cae8fc9cd352989cce6b7b4f3f33fd0d66d819208c84065e9fa5aa"
    else
      url "https://github.com/mklab-se/stafett/releases/download/v#{version}/stafett-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "6d9e24657933b70be8a31e6caa9c57c5bbc05ef4bdf25d0b5ca4136f8f598695"
    end
  end

  on_linux do
    url "https://github.com/mklab-se/stafett/releases/download/v#{version}/stafett-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "d2c62f5f2a19ce9e0dba3cc695cfe0973028c5f1520648f89b1de32e6ff6905a"
  end

  def install
    bin.install "stafett"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stafett --version")
  end
end
