class Dvd < Formula
  desc "Create beautiful animated SVGs"
  homepage "https://github.com/tool3/dvd-cli"
  version "1.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tool3/dvd/releases/download/v1.5.0/dvd-darwin-arm64.tar.gz"
      sha256 "c9f7c8a498c600cc0a51d4a3425b09b33c6474541874838ff850a587ec697db8"
    else
      url "https://github.com/tool3/dvd/releases/download/v1.5.0/dvd-darwin-x64.tar.gz"
      sha256 "302bc2a71e1dd593b6a6f6669d72d1111bc2430c755daba35b3b5c58a127faf7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tool3/dvd/releases/download/v1.5.0/dvd-linux-arm64.tar.gz"
      sha256 "0f6179a80b293b87b7a5507558d5d3159382d612ef786fddada08d6fc2a6566d"
    else
      url "https://github.com/tool3/dvd/releases/download/v1.5.0/dvd-linux-x64.tar.gz"
      sha256 "0ba6352c6f12f018faa2731aeaf96e8fc49d98e8daddd2dc2bd62c73ef961010"
    end
  end

  def install
    if Hardware::CPU.arm?
      if OS.mac?
        bin.install "dvd-darwin-arm64" => "dvd"
      else
        bin.install "dvd-linux-arm64" => "dvd"
      end
    else
      if OS.mac?
        bin.install "dvd-darwin-x64" => "dvd"
      else
        bin.install "dvd-linux-x64" => "dvd"
      end
    end
  end

  test do
    assert_match "dvd", shell_output("#{bin}/dvd --version")
  end
end
