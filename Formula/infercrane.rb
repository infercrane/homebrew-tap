class Infercrane < Formula
  desc "Run open models you own, with every change proven on your own traffic"
  homepage "https://github.com/infercrane/infercrane"
  # Generated release formulae substitute these template values from checksums.txt.
  version "2.2.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/infercrane/infercrane/releases/download/v2.2.0/infercrane_2.2.0_darwin_arm64.tar.gz"
      sha256 "188d1f61f093e63cf99105cfcc7dc3fde07c640722fc0243859d08a0068f573d"
    else
      url "https://github.com/infercrane/infercrane/releases/download/v2.2.0/infercrane_2.2.0_darwin_amd64.tar.gz"
      sha256 "17151ed69d24159189fcbdbfa515929469c80dca5a2c2fc95a900418df034132"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/infercrane/infercrane/releases/download/v2.2.0/infercrane_2.2.0_linux_arm64.tar.gz"
      sha256 "ce457161acf185eca020b843cf7bb614bd4e2d74f6203722f7ef9758f0d2afb3"
    else
      url "https://github.com/infercrane/infercrane/releases/download/v2.2.0/infercrane_2.2.0_linux_amd64.tar.gz"
      sha256 "64fae096af06b65a418816c6eb73cac2da8f21a56f92f9579f5662ec6c677ec3"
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
