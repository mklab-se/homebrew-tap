class RustyTmpl < Formula
  desc "An infinite canvas for your notes, stored as Markdown"
  homepage "https://github.com/mklab-se/skiss"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mklab-se/skiss/releases/download/v#{version}/skiss-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "2d5b2f91bd2536ed309829b2e31308e8c36062416cb8918b315df158ead5063b"
    else
      url "https://github.com/mklab-se/skiss/releases/download/v#{version}/skiss-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "d36eaf785ac31c34fb854b72773cb5f3425b8515fea670f3a9f2b7e64d28e0c8"
    end
  end

  on_linux do
    url "https://github.com/mklab-se/skiss/releases/download/v#{version}/skiss-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "e09edf7a43191f018ec32754fd9b9e2a5a8c71b292130cc9fc1b1bef190af6f4"
  end

  def install
    bin.install "skiss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skiss --version")
  end
end
