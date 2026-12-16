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
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.17.2/tg-darwin-arm64"
      sha256 "e21467d2b9d1118a907e10ba55f5751b30b872a4f8e197404181779568be3fa7"
    end
    on_intel do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.17.2/tg-darwin-x64"
      sha256 "69ac7f6903c76951ab1a850fc44e8c99cfbde1464db458f2159a85098e45416c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.17.2/tg-linux-arm64"
      sha256 "6d33689667bf1b81da3834bcaf62ace943abc9544bb6565fc40d6fa292b7289a"
    end
    on_intel do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.17.2/tg-linux-x64"
      sha256 "305981ce95e310b69e300aac1369353b5cc7908e8a3e06d824ae21f2e7b273a8"
    end
  end

  resource "notice" do
    url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.17.2/NOTICE"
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
