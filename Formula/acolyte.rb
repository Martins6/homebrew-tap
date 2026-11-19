class Acolyte < Formula
  desc "Runtime for a folder of agents, powered by OpenCode"
  homepage "https://github.com/Martins6/acolyte"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/acolyte/releases/download/v0.7.1/acolyte_darwin_arm64.tar.gz"
      sha256 "baf2ba8f6c4de6c3acdbe4da86eae837257ba3be336083a05ad4ac885e6ee9f3"
    else
      url "https://github.com/Martins6/acolyte/releases/download/v0.7.1/acolyte_darwin_amd64.tar.gz"
      sha256 "ab8a12304b5de5d1bc3af4aa6a74831079bfd855882f0c9a1fd859c63d09b8bd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/acolyte/releases/download/v0.7.1/acolyte_linux_arm64.tar.gz"
      sha256 "d60fd7e03add21caa07e04796ab007b0b6ddcb33bed7338a98eea3b53c55e39a"
    else
      url "https://github.com/Martins6/acolyte/releases/download/v0.7.1/acolyte_linux_amd64.tar.gz"
      sha256 "776f95467e2e04fc6718750ea91c659649afe2d260fb50afced96cc392c56a7d"
    end
  end

  def install
    bin.install "acolyte"
  end

  test do
    assert_match "acolyte v0.7.1", shell_output("#{bin}/acolyte version")
  end
end
