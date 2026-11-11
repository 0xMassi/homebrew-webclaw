class Webclaw < Formula
  desc "The fastest web scraper for AI agents. 67% fewer tokens. Sub-ms extraction."
  homepage "https://webclaw.io"
  license "AGPL-3.0-only"
  version "0.7.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.4/webclaw-v0.7.4-aarch64-apple-darwin.tar.gz"
      sha256 "b3aed64ee8afbef8bda2064f940e7ec53adca8e199355c33b4457dfc031ddd8a"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.4/webclaw-v0.7.4-x86_64-apple-darwin.tar.gz"
      sha256 "a47e7c0f895da59ab14808ee7d3253b14248cecca6c9458a7cc19d61a64f4025"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.4/webclaw-v0.7.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dbdcd336ac48c6161d52f3ede6291de65ecb5ce89603c6ec48ac6e7755f0325c"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.4/webclaw-v0.7.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "91817a377f343b368828ed79c9ae765bfa7ce3203c0fc9a49204154b44ead167"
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
