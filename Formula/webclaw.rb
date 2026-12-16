class Webclaw < Formula
  desc "The fastest web scraper for AI agents. 67% fewer tokens. Sub-ms extraction."
  homepage "https://webclaw.io"
  license "AGPL-3.0-only"
  version "0.7.11"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.11/webclaw-v0.7.11-aarch64-apple-darwin.tar.gz"
      sha256 "4029dff1ebe3bddb5415d0c6c85b3c461dfeb4458e5483ca29c05e3a6d68e9c6"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.11/webclaw-v0.7.11-x86_64-apple-darwin.tar.gz"
      sha256 "3493235cc579b7fd2d79d6acc725ec6cf8644053b2c888a468de6cf89eae20aa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.11/webclaw-v0.7.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "74794077a30358731008ed23171218d8d9322f51c76c0a43d38da4d488baabbd"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.11/webclaw-v0.7.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12a1ab424baa1255f9692bd7610f4615e7d671143191402d6d9f06c21a0a52be"
    end
  end

  def install
    bin.install "webclaw"
    bin.install "webclaw-mcp"
    bin.install "webclaw-server"
  end

  test do
    assert_match "webclaw", shell_output("#{bin}/webclaw --version")
  end
end
