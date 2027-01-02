class OpencodeJobs < Formula
  desc "Schedule recurring OpenCode agent jobs with launchd, systemd, or cron"
  homepage "https://github.com/Martins6/opencode-jobs"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/opencode-jobs/releases/download/v0.3.0/opencode-jobs_darwin_arm64.tar.gz"
      sha256 "a6a2769208ef2099f72b869ed02b6c14f9634aa100286a0c72f842874a9293dd"
    else
      url "https://github.com/Martins6/opencode-jobs/releases/download/v0.3.0/opencode-jobs_darwin_amd64.tar.gz"
      sha256 "aa12d6b279b470da3fdb39dd783b10bcadf7a75b3d6acb74ebe042306c26b4a9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/opencode-jobs/releases/download/v0.3.0/opencode-jobs_linux_arm64.tar.gz"
      sha256 "d29c104b6ee960224d12e094b6535216a6d5c4b3599df3ac769028b4585d62a0"
    else
      url "https://github.com/Martins6/opencode-jobs/releases/download/v0.3.0/opencode-jobs_linux_amd64.tar.gz"
      sha256 "4ed79d516fa6d053274d3a1f45d628d4942de940e3670443c9ac7955585f65d4"
    end
  end

  def install
    bin.install "opencode-jobs"
  end

  test do
    assert_match "opencode-jobs", shell_output("#{bin}/opencode-jobs version")
  end
end
