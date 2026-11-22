class Infercrane < Formula
  desc "Operate self-hosted models behind one OpenAI-compatible endpoint"
  homepage "https://github.com/infercrane/infercrane"
  # Generated release formulae substitute these template values from checksums.txt.
  version "1.0.0-rc.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/infercrane/infercrane/releases/download/v1.0.0-rc.4/infercrane_1.0.0-rc.4_darwin_arm64.tar.gz"
      sha256 "4f4352ba9c6e83bb2c439361ef8d9f5b2996b30ae8d56e11956a8860ef95a9e3"
    else
      url "https://github.com/infercrane/infercrane/releases/download/v1.0.0-rc.4/infercrane_1.0.0-rc.4_darwin_amd64.tar.gz"
      sha256 "bcd54df346fed0a5053d1003e200c38a1b90388901c541426f6164a84032af11"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/infercrane/infercrane/releases/download/v1.0.0-rc.4/infercrane_1.0.0-rc.4_linux_arm64.tar.gz"
      sha256 "0d5e7bfb31efe68a8b5fa95c5d30f3502b58803ea5706d352ea0e451f06e8eec"
    else
      url "https://github.com/infercrane/infercrane/releases/download/v1.0.0-rc.4/infercrane_1.0.0-rc.4_linux_amd64.tar.gz"
      sha256 "412d12d6d08dbe7f257e0fc836f17f9cd7525e734bc576b775ad1ce191953653"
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
