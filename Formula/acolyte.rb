class Acolyte < Formula
  desc "Runtime for a folder of agents, powered by OpenCode"
  homepage "https://github.com/Martins6/acolyte"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/acolyte/releases/download/v0.8.0/acolyte_darwin_arm64.tar.gz"
      sha256 "f40a6b7ded3952fa9f0b921c854fb337094d555dee0a1c878779446ad0bc32f7"
    else
      url "https://github.com/Martins6/acolyte/releases/download/v0.8.0/acolyte_darwin_amd64.tar.gz"
      sha256 "0bdf287847d38f09d49c88bd834f89975617d08533270ac9996f17aede35a9f4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/acolyte/releases/download/v0.8.0/acolyte_linux_arm64.tar.gz"
      sha256 "0b5d3aabf829925b1f401d6ec94b70d909cfcdc84a02c6850a8f6b9fcf16dab7"
    else
      url "https://github.com/Martins6/acolyte/releases/download/v0.8.0/acolyte_linux_amd64.tar.gz"
      sha256 "b0404dae9116920d391ba75fb5466167faeca30a338c155e4eb5101ce30ae452"
    end
  end

  def install
    bin.install "acolyte"
  end

  test do
    assert_match "acolyte v0.8.0", shell_output("#{bin}/acolyte version")
  end
end
