class Webclaw < Formula
  desc "The fastest web scraper for AI agents. 67% fewer tokens. Sub-ms extraction."
  homepage "https://webclaw.io"
  license "AGPL-3.0-only"
  version "0.7.7"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.7/webclaw-v0.7.7-aarch64-apple-darwin.tar.gz"
      sha256 "6d28f282fa329ca65569abd40e34679990da17f66702b7ae65b74042d94e4c17"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.7/webclaw-v0.7.7-x86_64-apple-darwin.tar.gz"
      sha256 "6013963b284a166fbb54fe37bc1237c0246edbcb920dca7af7e3f75ab1a3562a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.7/webclaw-v0.7.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f4a067f0a4d152bc2c84270fdd3eb6263d00cacb2b5d75035751cc686f3b5f8c"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.7/webclaw-v0.7.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2edcb7b96948228ee9d85c2e92c92b946c8934725c0f09317cae25773c0d9d0f"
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
