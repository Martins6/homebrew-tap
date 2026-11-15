class Acolyte < Formula
  desc "Runtime for a folder of agents, powered by OpenCode"
  homepage "https://github.com/Martins6/acolyte"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/acolyte/releases/download/v0.7.0/acolyte_darwin_arm64.tar.gz"
      sha256 "04348542f6fee1a82a4bf5468099f62d526214ed01f100f49c4d4c85ad588eb3"
    else
      url "https://github.com/Martins6/acolyte/releases/download/v0.7.0/acolyte_darwin_amd64.tar.gz"
      sha256 "694c237375974d96dc8f5b209a4855bb942acdd469b8e6e80cc4d89c4d368fd4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/acolyte/releases/download/v0.7.0/acolyte_linux_arm64.tar.gz"
      sha256 "ac8a5722e771c212998258ec1b1acdb4d157bf6b5a0b94197505f4b2cf7bc7a5"
    else
      url "https://github.com/Martins6/acolyte/releases/download/v0.7.0/acolyte_linux_amd64.tar.gz"
      sha256 "1d3708e0a07a431c907724ac09047662f684c216b452793424a34ca69a8e92e1"
    end
  end

  def install
    bin.install "acolyte"
  end

  test do
    assert_match "acolyte v0.7.0", shell_output("#{bin}/acolyte version")
  end
end
