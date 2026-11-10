class Webclaw < Formula
  desc "The fastest web scraper for AI agents. 67% fewer tokens. Sub-ms extraction."
  homepage "https://webclaw.io"
  license "AGPL-3.0-only"
  version "0.7.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.3/webclaw-v0.7.3-aarch64-apple-darwin.tar.gz"
      sha256 "9671b7bf092c1d1a8a04a489cca9aa131403c46c9409e5f027bd4d04816a4dbd"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.3/webclaw-v0.7.3-x86_64-apple-darwin.tar.gz"
      sha256 "ea61d9339c521b8329d5024586708dff4eecadf05f436a96b145991f940adb74"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.3/webclaw-v0.7.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "65e466a52e654766914057a92d5b2c05383fba99dacdc0030078b9e4eac9670c"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.3/webclaw-v0.7.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "701c473ff762f5477d84792ff30a98c1b9bb00ceae7e0f49be224fefba128ebd"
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
