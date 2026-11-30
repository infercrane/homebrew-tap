class Infercrane < Formula
  desc "Run open models you own, with every change proven on your own traffic"
  homepage "https://github.com/infercrane/infercrane"
  # Generated release formulae substitute these template values from checksums.txt.
  version "2.3.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/infercrane/infercrane/releases/download/v2.3.0/infercrane_2.3.0_darwin_arm64.tar.gz"
      sha256 "16464a7277b97bbe89055b8695cd3a13d1933b8dd6b9247370cad5cce0e00530"
    else
      url "https://github.com/infercrane/infercrane/releases/download/v2.3.0/infercrane_2.3.0_darwin_amd64.tar.gz"
      sha256 "f8a0a1b5e68f1d637d99e57b24c14646c237cea8527fcf1eb552c642c33acf4a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/infercrane/infercrane/releases/download/v2.3.0/infercrane_2.3.0_linux_arm64.tar.gz"
      sha256 "6d795af337b9dc375684308d1cf72709777b4315301fe2793f3985f33e394115"
    else
      url "https://github.com/infercrane/infercrane/releases/download/v2.3.0/infercrane_2.3.0_linux_amd64.tar.gz"
      sha256 "04e63f7d7a0a3550c2cdfec6eac682065487659e3b8d5636311b0639529216ac"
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
