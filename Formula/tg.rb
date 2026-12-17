class Tg < Formula
  desc "Telegram CLI with a local cache, a sync daemon and full MTProto API access"
  homepage "https://tg.sergeybaus.com"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.18.0/tg-darwin-arm64"
      sha256 "52e176bc7b5e12907640bebf9ec2654b1e2b488315dcc2c461472ee4679674e9"
    end
    on_intel do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.18.0/tg-darwin-x64"
      sha256 "91d5d4f5b912aa60bf8d759c38d49edda58877b41932cffb22160aacf873dec7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.18.0/tg-linux-arm64"
      sha256 "5e3ad627d95e8f86520e77334942ccd78f0e614bee022bd31fbbba0247f084d0"
    end
    on_intel do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.18.0/tg-linux-x64"
      sha256 "8f3d6e6f1c0c0861bb4507605c95f7fedba6a4035f3743561a8de97e73413fef"
    end
  end

  resource "notice" do
    url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.18.0/NOTICE"
    sha256 "d4e4918ec37b431c876bdd902a67113fb8da7819c29906c47afc202f678755c0"
  end

  def install
    bin.install Dir["tg-*"].first => "tg"
    resource("notice").stage { prefix.install "NOTICE" }
  end

  def caveats
    <<~EOS
      tg shares usage stats with its author: how often it runs, which features are used,
      errors, version and OS, tied to a random install ID. It never sends your files,
      arguments or account names. Turn it off with "tg telemetry off" or DO_NOT_TRACK=1.
      Details: https://usage.sergeybaus.com
    EOS
  end

  test do
    ENV["TELEGRAM_SYNC_CLI_TELEMETRY"] = "0"
    assert_equal version.to_s, shell_output("#{bin}/tg --version").strip
    assert_match '"enabled": false', shell_output("#{bin}/tg telemetry status --json")
  end
end
