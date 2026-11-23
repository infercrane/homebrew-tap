class Infercrane < Formula
  desc "Operate self-hosted models behind one OpenAI-compatible endpoint"
  homepage "https://github.com/infercrane/infercrane"
  # Generated release formulae substitute these template values from checksums.txt.
  version "2.0.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/infercrane/infercrane/releases/download/v2.0.2/infercrane_2.0.2_darwin_arm64.tar.gz"
      sha256 "e50cf1b257315d236949ee921f23c67dc485c8ce9ae8c55ddf31115ab7b8d692"
    else
      url "https://github.com/infercrane/infercrane/releases/download/v2.0.2/infercrane_2.0.2_darwin_amd64.tar.gz"
      sha256 "7da35db63c05b8731215fd2f1ae2e51b8848f3e198c5f3780f082313a41f3966"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/infercrane/infercrane/releases/download/v2.0.2/infercrane_2.0.2_linux_arm64.tar.gz"
      sha256 "01d1c47f6eca987fceacfed901dfdba1120eb64e1e8f40da4eb21412fd87276b"
    else
      url "https://github.com/infercrane/infercrane/releases/download/v2.0.2/infercrane_2.0.2_linux_amd64.tar.gz"
      sha256 "45ad45409d88ea89276f29b3b098af7d74f24bd538c21ea7f1e212d7e7c62ea0"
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
