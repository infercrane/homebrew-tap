class Infercrane < Formula
  desc "Operate self-hosted models behind one OpenAI-compatible endpoint"
  homepage "https://github.com/infercrane/infercrane"
  # Generated release formulae substitute these template values from checksums.txt.
  version "1.0.0-rc.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/infercrane/infercrane/releases/download/v1.0.0-rc.1/infercrane_1.0.0-rc.1_darwin_arm64.tar.gz"
      sha256 "843fb77f751a37160439b96259129018b467730ad5bf8f7b241a02fe5364cb62"
    else
      url "https://github.com/infercrane/infercrane/releases/download/v1.0.0-rc.1/infercrane_1.0.0-rc.1_darwin_amd64.tar.gz"
      sha256 "ae8f340137dfdbea1c5e5cd4e53b4eebf7e053ffd953f922ef9584811362b3c3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/infercrane/infercrane/releases/download/v1.0.0-rc.1/infercrane_1.0.0-rc.1_linux_arm64.tar.gz"
      sha256 "fc3d1c4892628459946ea1a2c25217e0d4b958532446685bdac7c2cdb3365cc8"
    else
      url "https://github.com/infercrane/infercrane/releases/download/v1.0.0-rc.1/infercrane_1.0.0-rc.1_linux_amd64.tar.gz"
      sha256 "f44984831dc2b456476e60479037f58add6f86bdd8d1394a72a95dc6de1c3368"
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
