class Webclaw < Formula
  desc "The fastest web scraper for AI agents. 67% fewer tokens. Sub-ms extraction."
  homepage "https://webclaw.io"
  license "AGPL-3.0-only"
  version "1.0.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v1.0.0/webclaw-v1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "2244c8ad7a68f12d4056fd87750e58532529bc51613dca546bd53a76c3333ffc"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v1.0.0/webclaw-v1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "491fd6a65650a80cc3d7e7301ac345c70a5bfedf60cd5f2d52c2cb3b2379ad10"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v1.0.0/webclaw-v1.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bddfdc59f8c3b6ba6473def45d4874de68fac5e1eb629bebfe67a2e9e21283ed"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v1.0.0/webclaw-v1.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12e7403dc4aab2c48aa96dc6a622f5c5da29b2ced4d3120bb03b02087d32e170"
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
