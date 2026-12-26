class TelegramNotify < Formula
  desc "Send one-shot Telegram notifications from the command line"
  homepage "https://github.com/Martins6/telegram-notify"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/telegram-notify/releases/download/v0.1.1/telegram-notify_darwin_arm64.tar.gz"
      sha256 "2e590e8d5860f36670eef3cf146d65b8a643c021ec27099ad4e2848a16aa2c94"
    else
      url "https://github.com/Martins6/telegram-notify/releases/download/v0.1.1/telegram-notify_darwin_amd64.tar.gz"
      sha256 "c0ff5e387717407ea77d2ddd00dd8291963e370a3ccd683780a18fba31c7de90"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/telegram-notify/releases/download/v0.1.1/telegram-notify_linux_arm64.tar.gz"
      sha256 "b0f9001c66ce9b7aeedd72dafa14986fc252e7a0289c04f382bf3d1f546f6ba0"
    else
      url "https://github.com/Martins6/telegram-notify/releases/download/v0.1.1/telegram-notify_linux_amd64.tar.gz"
      sha256 "04efb9e13f130a7f5a9dde93f8562310c10fb80d665922fa04a048be77226ea1"
    end
  end

  def install
    bin.install "telegram-notify"
  end

  test do
    assert_match "telegram-notify", shell_output("#{bin}/telegram-notify version")
  end
end
