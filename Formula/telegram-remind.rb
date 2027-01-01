class TelegramRemind < Formula
  desc "Telegram reminder CLI with a durable scheduler: bot hub, catch-up after downtime"
  homepage "https://github.com/Martins6/telegram-remind"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.2/telegram-remind_darwin_arm64.tar.gz"
      sha256 "4b2528ced9aa26d84937030d86990f1dbc1097ca7b4f3503826f3c4c2c98b46c"
    else
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.2/telegram-remind_darwin_amd64.tar.gz"
      sha256 "8d99222dcf62ad1ae7abde8ed4aad7d2c8f0fa01e8f6117b9b935d55a3981b86"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.2/telegram-remind_linux_arm64.tar.gz"
      sha256 "c9f8912167eff35a540d216792ea1dc414ab19410287795e942b4b4e02681924"
    else
      url "https://github.com/Martins6/telegram-remind/releases/download/v0.1.2/telegram-remind_linux_amd64.tar.gz"
      sha256 "be89c3f3d5a8c7da5940dd4f85a311be934fb3ef9a730ddbf1c255e4c5d4a15b"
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
