class TelegramNotify < Formula
  desc "Send one-shot Telegram notifications from the command line"
  homepage "https://github.com/Martins6/telegram-notify"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/telegram-notify/releases/download/v0.1.0/telegram-notify_darwin_arm64.tar.gz"
      sha256 "ef3f3a4db10c08895c5b6bcd238f458b123ca140969809fd8d19dbf37bb5b37b"
    else
      url "https://github.com/Martins6/telegram-notify/releases/download/v0.1.0/telegram-notify_darwin_amd64.tar.gz"
      sha256 "d6941eee1ffde05f8dc113b1970ec2056c66200bbb2e9c9959969e4903a651e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Martins6/telegram-notify/releases/download/v0.1.0/telegram-notify_linux_arm64.tar.gz"
      sha256 "27b3eede3795782589b8bf428211e30f3aa324621c46444923d2b181b51b850e"
    else
      url "https://github.com/Martins6/telegram-notify/releases/download/v0.1.0/telegram-notify_linux_amd64.tar.gz"
      sha256 "212b53e00a6aca947fac8b849a2fee19bb999293200102b286a8b2e41daaa5f3"
    end
  end

  def install
    bin.install "telegram-notify"
  end

  test do
    assert_match "telegram-notify", shell_output("#{bin}/telegram-notify version")
  end
end
