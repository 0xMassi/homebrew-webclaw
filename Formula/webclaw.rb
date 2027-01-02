class Webclaw < Formula
  desc "The fastest web scraper for AI agents. 67% fewer tokens. Sub-ms extraction."
  homepage "https://webclaw.io"
  license "AGPL-3.0-only"
  version "1.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v1.1.0/webclaw-v1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "3e17e4923568d674110065512820109df29a2a7c2bbd84fe76c92a82c491d509"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v1.1.0/webclaw-v1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "c7d71557e2d2e650fddb952c462cee379bcfcb0aa4c271659638178e7540f259"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v1.1.0/webclaw-v1.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d2d9ff27f99a8714c59765e2f8a6ab184fa604c434e855132e6b421a6b4f6337"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v1.1.0/webclaw-v1.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "58ee0e7d56bd89fac424ce5e6dc6f6220afaf730c754b0064429f97b77850cff"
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
