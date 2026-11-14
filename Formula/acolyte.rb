class Acolyte < Formula
  desc "Runtime for a folder of agents, powered by OpenCode"
  homepage "https://github.com/Martins6/acolyte"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/acolyte/releases/download/v0.6.0/acolyte_darwin_arm64.tar.gz"
      sha256 "291c24aa61808c16b547d864b5e929180b810e6c4b8663b38554c4b9f353b154"
    else
      url "https://github.com/Martins6/acolyte/releases/download/v0.6.0/acolyte_darwin_amd64.tar.gz"
      sha256 "5e37d3038d5886d38c2aa4f0dc71e2d4d475f04b2399e1abb8162c3c260c7e6d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/acolyte/releases/download/v0.6.0/acolyte_linux_arm64.tar.gz"
      sha256 "eb283a1f57bed71d2077160d9d28f071f95aab2aced501e933193c1144c56394"
    else
      url "https://github.com/Martins6/acolyte/releases/download/v0.6.0/acolyte_linux_amd64.tar.gz"
      sha256 "5c93091b47a4dfae10e37de98c8b9559998bddb319d35ed0df6270e67cbf2e81"
    end
  end

  def install
    bin.install "acolyte"
  end

  test do
    assert_match "acolyte v0.6.0", shell_output("#{bin}/acolyte version")
  end
end
