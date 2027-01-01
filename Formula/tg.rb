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
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.20.0/tg-darwin-arm64"
      sha256 "8ed8eeb64603b187f962d8ec2b8ad0ae44f6185321a295db8bdc8d32a0575f0b"
    end
    on_intel do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.20.0/tg-darwin-x64"
      sha256 "572692c3c78712ea855b0b31c3ad84d30e0dd30dc7f88c4f1f5abe782014b1c8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.20.0/tg-linux-arm64"
      sha256 "13be855125ae327e04848f85b5ca016837a1bd25411fecb32cfba46c1bc39ff6"
    end
    on_intel do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.20.0/tg-linux-x64"
      sha256 "0ace22dfb1fc2f652b57d5567854fb8017d35cf4198a118496efec71c7cc3d3c"
    end
  end

  resource "notice" do
    url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.20.0/NOTICE"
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
