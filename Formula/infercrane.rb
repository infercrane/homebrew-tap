class Infercrane < Formula
  desc "Operate self-hosted models behind one OpenAI-compatible endpoint"
  homepage "https://github.com/infercrane/infercrane"
  # Generated release formulae substitute these template values from checksums.txt.
  version "2.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/infercrane/infercrane/releases/download/v2.1.0/infercrane_2.1.0_darwin_arm64.tar.gz"
      sha256 "cbb13cf24c9019f8a92cf63c092def6b4e162df4c37dcfee7bbd809a7ecc0bf3"
    else
      url "https://github.com/infercrane/infercrane/releases/download/v2.1.0/infercrane_2.1.0_darwin_amd64.tar.gz"
      sha256 "441958f1d8f9dfbc34caa9c8d62134c4f585f3662577be0fd31f26ddcd3da74d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/infercrane/infercrane/releases/download/v2.1.0/infercrane_2.1.0_linux_arm64.tar.gz"
      sha256 "eb91c349c4e0ef9e9f6de3a8c6f67db732109e028d5aa19b1100805cafda2bf6"
    else
      url "https://github.com/infercrane/infercrane/releases/download/v2.1.0/infercrane_2.1.0_linux_amd64.tar.gz"
      sha256 "3dddffb8037089dddd953b059f6f0ff4d515c03e55299c457572adbc2c1d4615"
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
