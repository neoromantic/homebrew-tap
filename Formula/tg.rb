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
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.18.1/tg-darwin-arm64"
      sha256 "cabde22ac924967ec7880e388b440f035766c7b15b2e8cc3a09362739dffeca2"
    end
    on_intel do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.18.1/tg-darwin-x64"
      sha256 "d1bc2a00ea80659d77351c2e941ab530a45a1c295098049ed647f4e72d08dcb7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.18.1/tg-linux-arm64"
      sha256 "c68df85980b1f65e42f3ce7b0a201f32db664d1357c80df896257bf68b2339ab"
    end
    on_intel do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.18.1/tg-linux-x64"
      sha256 "f0a3ef5c15132892b6b326cc0fb9389907127ed23a44c18d97cad50a408157bb"
    end
  end

  resource "notice" do
    url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.18.1/NOTICE"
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
