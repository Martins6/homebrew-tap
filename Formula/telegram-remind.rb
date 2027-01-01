class TelegramRemind < Formula
  desc "Telegram reminder CLI with a durable scheduler: bot hub, catch-up after downtime"
  homepage "https://github.com/Martins6/telegram-remind"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.4/telegram-remind_darwin_arm64.tar.gz"
      sha256 "14a39d1c4d072dd5f10d9d031d81e15be2a20805e6e77b8ea0f6553c36f24890"
    else
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.4/telegram-remind_darwin_amd64.tar.gz"
      sha256 "f6ef7c8454a4be83e0480c01c6083fc89fa35c92607b83b2f5d9e32748db0b8b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.4/telegram-remind_linux_arm64.tar.gz"
      sha256 "36b68c7ecf04c05a06b21034d6e5d40a63146988186e67aca31844555bd878a9"
    else
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.4/telegram-remind_linux_amd64.tar.gz"
      sha256 "bb524069fda87427c2f5f4e6b53305097797e138bfcc8e51fcfc2adc8fe10307"
    end
  end

  def install
    bin.install "telegram-remind"
  end

  # launchd user agent. keep_alive restarts only on abnormal exit, so
  # "already running" and "schema from a newer binary" exit 0 stay quiet.
  # The daemon rotates its own log in ~/.telegram-remind/serve.log; launchd
  # only captures stray stdout/stderr here.
  service do
    run [opt_bin/"telegram-remind", "serve"]
    keep_alive successful_exit: false
    log_path var/"log/telegram-remind.launchd.log"
    error_log_path var/"log/telegram-remind.launchd.log"
  end

  test do
    assert_match "telegram-remind", shell_output("#{bin}/telegram-remind version")
  end
end
