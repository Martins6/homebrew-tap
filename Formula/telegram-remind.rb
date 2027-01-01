class TelegramRemind < Formula
  desc "Telegram reminder CLI with a durable scheduler: bot hub, catch-up after downtime"
  homepage "https://github.com/Martins6/telegram-remind"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.1/telegram-remind_darwin_arm64.tar.gz"
      sha256 "9e2c3b963b8c7e4aa6638c8842fa85d453fc942f8872ddcaa882352812357c1f"
    else
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.1/telegram-remind_darwin_amd64.tar.gz"
      sha256 "67a77946ba810bef06c796139d0fe5a1f84ecbaf3698f53e3266c8bea0051fbf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.1/telegram-remind_linux_arm64.tar.gz"
      sha256 "73baf41cef38818a7a25bf96226eee66513fb1213f989c797a7a195f798efee9"
    else
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.1/telegram-remind_linux_amd64.tar.gz"
      sha256 "9bff3ffd1d3600f9523ac4c7b55b026496b11bfdac38cfefac06ffd00cdf4d69"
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
