class Acolyte < Formula
  desc "Runtime for a folder of agents, powered by OpenCode"
  homepage "https://github.com/Martins6/acolyte"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/acolyte/releases/download/v0.10.0/acolyte_darwin_arm64.tar.gz"
      sha256 "3c78ab6460d5e2be1de52ef6fbc30ec1e9a8ee5e4a82150d4742e27dee5fb9d0"
    else
      url "https://github.com/Martins6/acolyte/releases/download/v0.10.0/acolyte_darwin_amd64.tar.gz"
      sha256 "4a0333df1b686c591d8fca0faeeaf077c39a21825bdff05ad8c15e29103ae760"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/acolyte/releases/download/v0.10.0/acolyte_linux_arm64.tar.gz"
      sha256 "1cbad9dc74a066c77baf3a7726b64a3080415fb33bb7f29f0edd634ecd60235e"
    else
      url "https://github.com/Martins6/acolyte/releases/download/v0.10.0/acolyte_linux_amd64.tar.gz"
      sha256 "5774850cb2ed096d7a6a7d8adc22238712f55a02ccfc9a611176e452ca348296"
    end
  end

  def install
    bin.install "acolyte"
  end

  test do
    assert_match "acolyte v0.10.0", shell_output("#{bin}/acolyte version")
  end
end
