class Stafett < Formula
  desc "Shared memory for all your AI harnesses"
  homepage "https://github.com/mklab-se/stafett"
  version "0.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mklab-se/stafett/releases/download/v#{version}/stafett-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "afb0910fd8ee44453c242cacb0c5859794c80ba85f38e51dfbd297568a467c25"
    else
      url "https://github.com/mklab-se/stafett/releases/download/v#{version}/stafett-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "64bc6f90b98ea06c46a8d011d0a37516fae7eedd334483c8f8754e5d261fcc56"
    end
  end

  on_linux do
    url "https://github.com/mklab-se/stafett/releases/download/v#{version}/stafett-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "4a5520b79737f2797ada01c98c6ab46c06b08bb9ea91b0301ce334ff0f3e6ee9"
  end

  def install
    bin.install "stafett"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stafett --version")
  end
end
