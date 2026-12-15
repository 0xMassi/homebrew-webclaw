class Webclaw < Formula
  desc "The fastest web scraper for AI agents. 67% fewer tokens. Sub-ms extraction."
  homepage "https://webclaw.io"
  license "AGPL-3.0-only"
  version "0.7.8"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.8/webclaw-v0.7.8-aarch64-apple-darwin.tar.gz"
      sha256 "3c670ea37b48bc924e1f6b10ce8b8c945d43c45030407190fc4b1fca8f528073"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.8/webclaw-v0.7.8-x86_64-apple-darwin.tar.gz"
      sha256 "611b947899f9d6f0d9cb90ce94b99553d0a8ddb7ff0966e06718efc1d74171d9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.8/webclaw-v0.7.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a7fc2205a6a85a1e69b1663442b024d13de51c5e0e37fa91567f02bc14602bf8"
    else
      url "https://github.com/0xMassi/webclaw/releases/download/v0.7.8/webclaw-v0.7.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8aa1b1568c4359ecd2d79dc8bd4322e985d0209673470cb2bae0261fc9bacb40"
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
