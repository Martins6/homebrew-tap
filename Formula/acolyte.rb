class Acolyte < Formula
  desc "Runtime for a folder of agents, powered by OpenCode"
  homepage "https://github.com/Martins6/acolyte"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/acolyte/releases/download/v0.9.0/acolyte_darwin_arm64.tar.gz"
      sha256 "854b051e99c676c8ff84b6aea0886689f3233320df1998435778bed61dfe3068"
    else
      url "https://github.com/Martins6/acolyte/releases/download/v0.9.0/acolyte_darwin_amd64.tar.gz"
      sha256 "aa25e2d53f49ddd548e11de93e84de944949f3f2ada7b23028ef951189696fc4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/acolyte/releases/download/v0.9.0/acolyte_linux_arm64.tar.gz"
      sha256 "7b2f866d2241537fc3aafa71e41c8fe2562c6796298deec1cc54af9920a7a49c"
    else
      url "https://github.com/Martins6/acolyte/releases/download/v0.9.0/acolyte_linux_amd64.tar.gz"
      sha256 "ad8579f5af028931382616bfbfcd167f1b6aa52107249e8e45c16753e96cee5f"
    end
  end

  def install
    bin.install "acolyte"
  end

  test do
    assert_match "acolyte v0.9.0", shell_output("#{bin}/acolyte version")
  end
end
