class OpencodeJobs < Formula
  desc "Schedule recurring OpenCode agent jobs with launchd, systemd, or cron"
  homepage "https://github.com/Martins6/opencode-jobs"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/opencode-jobs/releases/download/v0.1.0/opencode-jobs_darwin_arm64.tar.gz"
      sha256 "764ede38593dba974717d831819cf9b404a815f1717ef2da3883465a154d721b"
    else
      url "https://github.com/Martins6/opencode-jobs/releases/download/v0.1.0/opencode-jobs_darwin_amd64.tar.gz"
      sha256 "4bd16e49ed90ab356e46799b4f83025e129e0404ddca4942f0f440428a240554"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/opencode-jobs/releases/download/v0.1.0/opencode-jobs_linux_arm64.tar.gz"
      sha256 "9d808db2c4f34c51c600ddf3aa0c65eca13d35713ac6123934ad982539145065"
    else
      url "https://github.com/Martins6/opencode-jobs/releases/download/v0.1.0/opencode-jobs_linux_amd64.tar.gz"
      sha256 "3903a3274470b98291f84c26e11963aca5598b362dd9980fd624be2395ebb90b"
    end
  end

  def install
    bin.install "opencode-jobs"
  end

  test do
    assert_match "opencode-jobs", shell_output("#{bin}/opencode-jobs version")
  end
end
