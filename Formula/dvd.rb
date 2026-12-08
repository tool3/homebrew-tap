class Dvd < Formula
  desc "Create beautiful animated SVGs"
  homepage "https://github.com/tool3/dvd-cli"
  version "1.4.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tool3/dvd/releases/download/v1.4.3/dvd-darwin-arm64.tar.gz"
      sha256 "89d66d0c012840e7877228636bffca9a3d599df9a353652dd42c2b2c1a7c2ffa"
    else
      url "https://github.com/tool3/dvd/releases/download/v1.4.3/dvd-darwin-x64.tar.gz"
      sha256 "a854318250840614ad31222fbd4d5bf01bae0d056fd598ac3a9b0d000c5aa83e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tool3/dvd/releases/download/v1.4.3/dvd-linux-arm64.tar.gz"
      sha256 "033d463123407a1b7538fd426c091b14dc3581ec7a46feac6fbf19a74464e7c6"
    else
      url "https://github.com/tool3/dvd/releases/download/v1.4.3/dvd-linux-x64.tar.gz"
      sha256 "13331ef9af0d847cc7b663453c7e8709a7edf711bb74174d4ed2634bfbc932f6"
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
