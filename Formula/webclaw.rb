class Webclaw < Formula
  desc "The fastest web scraper for AI agents. 67% fewer tokens. Sub-ms extraction."
  homepage "https://webclaw.io"
  license "AGPL-3.0-only"
  version "0.7.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.5/webclaw-v0.7.5-aarch64-apple-darwin.tar.gz"
      sha256 "391946f10896f07e8b1051aa70c659d480b9095a05e3eed26aac5afe97bd3d3f"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.5/webclaw-v0.7.5-x86_64-apple-darwin.tar.gz"
      sha256 "ef78b43008a7994998e8815f74f8217f63935b306e2cb0d29f35e723e1334227"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.5/webclaw-v0.7.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "891f13bdfd6af9ce729d5e1b22eed468dfc8bc8857e663a7403ba70acfb02972"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.5/webclaw-v0.7.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "085461c1bb4033ddb4e9be49f1852585fbec2a1e02b7b700e8a0a49618ff8369"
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
