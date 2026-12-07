class Dvd < Formula
  desc "Create beautiful animated SVGs"
  homepage "https://github.com/tool3/dvd-cli"
  version "1.4.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tool3/dvd/releases/download/v1.4.2/dvd-darwin-arm64.tar.gz"
      sha256 "1f7329314ceacc67d954c200094a62496d484509b5e6a39a2cf3a67eed4eb74a"
    else
      url "https://github.com/tool3/dvd/releases/download/v1.4.2/dvd-darwin-x64.tar.gz"
      sha256 "cf29af5ea72ddd0162f48b897040760a19966c8234cc5acf71b9510cfb0aebcd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tool3/dvd/releases/download/v1.4.2/dvd-linux-arm64.tar.gz"
      sha256 "520ed93502d4e3599b299ecdb00d977f10c745677094e357486da0875870349d"
    else
      url "https://github.com/tool3/dvd/releases/download/v1.4.2/dvd-linux-x64.tar.gz"
      sha256 "ca66ac2faf9ef2d8b3b550fc0fc0bfbc18940ca32605d1d50385e68af28675b2"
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
