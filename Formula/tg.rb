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
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.19.0/tg-darwin-arm64"
      sha256 "3c42b27085e542b2eef52ff159a868bece5a12ed340ce1a0b46fec7170c54a77"
    end
    on_intel do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.19.0/tg-darwin-x64"
      sha256 "62790f9ec0503cced845bb43a45182395819982c105c0250c6e320ffe5ba3f60"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.19.0/tg-linux-arm64"
      sha256 "35507e133e8f32892e58494cab2e7825c1d87389bee5fe84de71a32f35be8e5e"
    end
    on_intel do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.19.0/tg-linux-x64"
      sha256 "1caf6e33ea9a5a4d9195a201825cfb51b05f239c0d600e1953bc80ddc929f2eb"
    end
  end

  resource "notice" do
    url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.19.0/NOTICE"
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
