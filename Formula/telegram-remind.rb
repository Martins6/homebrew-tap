class TelegramRemind < Formula
  desc "Telegram reminder CLI with a durable scheduler: bot hub, catch-up after downtime"
  homepage "https://github.com/Martins6/telegram-remind"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.3/telegram-remind_darwin_arm64.tar.gz"
      sha256 "a7551c96d7c7e5ab552bc7052eaf58fe824cedd19cd655f7fdad88b12fcc8be2"
    else
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.3/telegram-remind_darwin_amd64.tar.gz"
      sha256 "053b288615d1fe3c38f7fb49a4cc8fe0f42d8bbe75d448763c7fbd7417572c40"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.3/telegram-remind_linux_arm64.tar.gz"
      sha256 "9e2acf8d9f3084c099145f4eb35d97cbdb246fdee531d54767204bc5285f7b42"
    else
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.3/telegram-remind_linux_amd64.tar.gz"
      sha256 "32e0f250c7dbb83733cc4316ee46c72d0dd8f94e7c3a52ed37e33fb531119418"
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
