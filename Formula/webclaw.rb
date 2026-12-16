class Webclaw < Formula
  desc "The fastest web scraper for AI agents. 67% fewer tokens. Sub-ms extraction."
  homepage "https://webclaw.io"
  license "AGPL-3.0-only"
  version "0.7.10"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.10/webclaw-v0.7.10-aarch64-apple-darwin.tar.gz"
      sha256 "742ba823be2629471531cb4cb4101b183c2e32262d60d06a7aea5b55383b4e04"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.10/webclaw-v0.7.10-x86_64-apple-darwin.tar.gz"
      sha256 "40b15bfaf4cb1443669af94ee8d881be4eee76dd66d5bc954ba1d24836c14171"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.10/webclaw-v0.7.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "74ed2d218e4179b8b9ae38992e312208c7533b3b5bcc17d183c236ec91fe9b61"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.10/webclaw-v0.7.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6223829e0f02b5a7fcb8c0c07aaf994d59660dca1a5c99ee9dce24e903ed58fa"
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
