class Chartscii < Formula
  desc "Create beautiful ascii charts"
  homepage "https://github.com/tool3/chartscii-cli"
  version "4.0.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tool3/chartscii/releases/download/v4.0.4/chartscii-darwin-arm64.tar.gz"
      sha256 "8294befdac17efd78553a7300d4f4673cc3aefb10892552fe68499ae3df43096"
    else
      url "https://github.com/tool3/chartscii/releases/download/v4.0.4/chartscii-darwin-x64.tar.gz"
      sha256 "3007c2c986ab45e4a859901d6757f2b0b3c47e822d01ecfc0ec59deff6feab70"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tool3/chartscii/releases/download/v4.0.4/chartscii-linux-arm64.tar.gz"
      sha256 "9ac09b5ea999dfca68415227b02b16f1f5d0634a4c05042a8d5e8b6dd95a49f5"
    else
      url "https://github.com/tool3/chartscii/releases/download/v4.0.4/chartscii-linux-x64.tar.gz"
      sha256 "a792c4614b65630ca2a4f648b8f86e40e53001b5b7a36e3999e0576ec737a7c3"
    end
  end

  def install
    if Hardware::CPU.arm?
      if OS.mac?
        bin.install "chartscii-darwin-arm64" => "chartscii"
      else
        bin.install "chartscii-linux-arm64" => "chartscii"
      end
    else
      if OS.mac?
        bin.install "chartscii-darwin-x64" => "chartscii"
      else
        bin.install "chartscii-linux-x64" => "chartscii"
      end
    end
  end

  test do
    assert_match "chartscii", shell_output("#{bin}/chartscii --version")
  end
end
