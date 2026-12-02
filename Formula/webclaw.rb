class Webclaw < Formula
  desc "The fastest web scraper for AI agents. 67% fewer tokens. Sub-ms extraction."
  homepage "https://webclaw.io"
  license "AGPL-3.0-only"
  version "0.7.6"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.6/webclaw-v0.7.6-aarch64-apple-darwin.tar.gz"
      sha256 "113c0b55efbe3e267125ff01389374fe30b17d3a4c45dfc61fb4b22827bd907c"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.6/webclaw-v0.7.6-x86_64-apple-darwin.tar.gz"
      sha256 "cfd5228731bec2936933ec057881e8c887455c44ca2bd6f38f439d1669fbd9fb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.6/webclaw-v0.7.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ddfdf33846fa8cdc01e49dfd393cd8a86cea61ffb17c771c17347816ea5098a"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.6/webclaw-v0.7.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2089bffd94374d5ca092f08119af3211f67473016cdc1136b245469cae45fe11"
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
