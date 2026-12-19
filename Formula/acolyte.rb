class Acolyte < Formula
  desc "Runtime for a folder of agents, powered by OpenCode"
  homepage "https://github.com/Martins6/acolyte"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/acolyte/releases/download/v0.8.2/acolyte_darwin_arm64.tar.gz"
      sha256 "40f37fcc803b22b2c90c646b4857937b455bf7c065822bc91a80f0a002f5e70b"
    else
      url "https://github.com/Martins6/acolyte/releases/download/v0.8.2/acolyte_darwin_amd64.tar.gz"
      sha256 "830925810b8b207c49572dc33a9363ca9c5cbf1244754cc01a01d1d6eb97009c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/acolyte/releases/download/v0.8.2/acolyte_linux_arm64.tar.gz"
      sha256 "695248315898ff61f64fcade8063b0e593cb676e965533fa0b91a44aaff88c88"
    else
      url "https://github.com/Martins6/acolyte/releases/download/v0.8.2/acolyte_linux_amd64.tar.gz"
      sha256 "85d4754e770fb7590cd22ffee53a2e23816608a96a3d45e396030f9e666f2ea2"
    end
  end

  def install
    bin.install "acolyte"
  end

  test do
    assert_match "acolyte v0.8.2", shell_output("#{bin}/acolyte version")
  end
end
