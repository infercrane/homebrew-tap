class Infercrane < Formula
  desc "Run open models you own, with every change proven on your own traffic"
  homepage "https://github.com/infercrane/infercrane"
  # Generated release formulae substitute these template values from checksums.txt.
  version "2.4.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/infercrane/infercrane/releases/download/v2.4.0/infercrane_2.4.0_darwin_arm64.tar.gz"
      sha256 "de58e34d8e6c4e3591fceec19cfc97e984091827969e4ec262016ff7f67acc17"
    else
      url "https://github.com/infercrane/infercrane/releases/download/v2.4.0/infercrane_2.4.0_darwin_amd64.tar.gz"
      sha256 "00bf3e42d043fb1790ffd136f158a1c4099ac2566d2303785b30d1c465eb6f2b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/infercrane/infercrane/releases/download/v2.4.0/infercrane_2.4.0_linux_arm64.tar.gz"
      sha256 "fa6af80a546deef5fa599c2d0eaa2927dd3f8943eed1ff3b466e3e28fcb0c887"
    else
      url "https://github.com/infercrane/infercrane/releases/download/v2.4.0/infercrane_2.4.0_linux_amd64.tar.gz"
      sha256 "7ff6c33301a83c822689cb907d703224443de79eed300d3ca0ba94984e07491a"
    end
  end

  def install
    bin.install "infercrane"
    generate_completions_from_executable(bin/"infercrane", "completion")
  end

  test do
    assert_match version.to_s.split("-").first, shell_output("#{bin}/infercrane version")
  end
end
