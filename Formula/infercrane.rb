class Infercrane < Formula
  desc "Run open models you own, with every change proven on your own traffic"
  homepage "https://github.com/infercrane/infercrane"
  # Generated release formulae substitute these template values from checksums.txt.
  version "2.3.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/infercrane/infercrane/releases/download/v2.3.1/infercrane_2.3.1_darwin_arm64.tar.gz"
      sha256 "fabf9ce07fb6e016d3bfa582c4e077ceda38b29fb2a2624d0adc62f7cc6f873d"
    else
      url "https://github.com/infercrane/infercrane/releases/download/v2.3.1/infercrane_2.3.1_darwin_amd64.tar.gz"
      sha256 "69fc9093a08d5a7eee1ad542d1938683f1ccf5daa33e18d6fa6ee3c2ce561f86"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/infercrane/infercrane/releases/download/v2.3.1/infercrane_2.3.1_linux_arm64.tar.gz"
      sha256 "9712e9e54ab48d9a3111723aeec801cfb6288f0af25f2d04b02cb45c1c6150a5"
    else
      url "https://github.com/infercrane/infercrane/releases/download/v2.3.1/infercrane_2.3.1_linux_amd64.tar.gz"
      sha256 "a7e3d99f2a79c69f81a67176298ed686d84a1cc2883a4129098415959d362b85"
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
