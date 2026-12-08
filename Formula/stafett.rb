class Stafett < Formula
  desc "Shared memory for all your AI harnesses"
  homepage "https://github.com/mklab-se/stafett"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mklab-se/stafett/releases/download/v#{version}/stafett-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "e7bf85a46c52c2f69cf052a62982c24a3dacf2208d34b99467392625eb464cfe"
    else
      url "https://github.com/mklab-se/stafett/releases/download/v#{version}/stafett-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "fdaf08585a8230b8cb9e0a3486ae9357f6c4664e120e62f9135d46d95e9445b6"
    end
  end

  on_linux do
    url "https://github.com/mklab-se/stafett/releases/download/v#{version}/stafett-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "e857ed68fbcf34f352dbe7cc1b8edad75282b081fbafafdee4d5eb1bc09f34be"
  end

  def install
    bin.install "stafett"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stafett --version")
  end
end
