class OpencodeJobs < Formula
  desc "Schedule recurring OpenCode agent jobs with launchd, systemd, or cron"
  homepage "https://github.com/Martins6/opencode-jobs"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/opencode-jobs/releases/download/v0.2.0/opencode-jobs_darwin_arm64.tar.gz"
      sha256 "d6ccc4cb0477ee966d1d4c1f13006a9e7051fc60578f73d5eb90790a69f27870"
    else
      url "https://github.com/Martins6/opencode-jobs/releases/download/v0.2.0/opencode-jobs_darwin_amd64.tar.gz"
      sha256 "469d9862dfca72c4debfe88e8fe7037b6c0027e76badd50e046615edd75b6dde"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/opencode-jobs/releases/download/v0.2.0/opencode-jobs_linux_arm64.tar.gz"
      sha256 "40a17ac4dfc2d40274e3ed56e06ebfec176d2c0d150cb3f11d62366775238903"
    else
      url "https://github.com/Martins6/opencode-jobs/releases/download/v0.2.0/opencode-jobs_linux_amd64.tar.gz"
      sha256 "fba736e3b714e39951b61788b74013d9fb262062c32a679a6f1c32bed1816626"
    end
  end

  def install
    bin.install "opencode-jobs"
  end

  test do
    assert_match "opencode-jobs", shell_output("#{bin}/opencode-jobs version")
  end
end
