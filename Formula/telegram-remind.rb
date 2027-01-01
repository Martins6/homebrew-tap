class TelegramRemind < Formula
  desc "Telegram reminder CLI with a durable scheduler: bot hub, catch-up after downtime"
  homepage "https://github.com/Martins6/telegram-remind"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.0/telegram-remind_darwin_arm64.tar.gz"
      sha256 "ec74e7eae51f2941cff8548413e264b7d7092ca40be063dd2ed75cc3b691cc7b"
    else
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.0/telegram-remind_darwin_amd64.tar.gz"
      sha256 "2abc169f3ac06befb65fd67ac3d266d62ed412f92b6d7622a8feec9e2b61c5bf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.0/telegram-remind_linux_arm64.tar.gz"
      sha256 "0c1b210613af07ab833f1bfe509c1d8ec7b3e2ae81472fb65372924bfda1f39a"
    else
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.0/telegram-remind_linux_amd64.tar.gz"
      sha256 "732a4a474210fd9326028de3c9ef7d1297a44344d2f539580910e8f307f758fb"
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
