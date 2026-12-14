class Acolyte < Formula
  desc "Runtime for a folder of agents, powered by OpenCode"
  homepage "https://github.com/Martins6/acolyte"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/acolyte/releases/download/v0.8.1/acolyte_darwin_arm64.tar.gz"
      sha256 "6c7f2bfa5757726f13ea8079bbf2eafdc6f55a2f889e2bd0c521e154c1d865ae"
    else
      url "https://github.com/Martins6/acolyte/releases/download/v0.8.1/acolyte_darwin_amd64.tar.gz"
      sha256 "6d34dff233b58669714cb66b34922b77a83dd432102aae4abc6ea8bbc42f171b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/acolyte/releases/download/v0.8.1/acolyte_linux_arm64.tar.gz"
      sha256 "53315e5dc5923c402732f9b265603fb7aefdd0a5ff790a43db187447122f4335"
    else
      url "https://github.com/Martins6/acolyte/releases/download/v0.8.1/acolyte_linux_amd64.tar.gz"
      sha256 "f53e0b5e4f60616b73f75dac8faae7430b946a7a20cfd8035872d5b176e06538"
    end
  end

  def install
    bin.install "acolyte"
  end

  test do
    assert_match "acolyte v0.8.1", shell_output("#{bin}/acolyte version")
  end
end
