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
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.16.0/tg-darwin-arm64"
      sha256 "794815ed0b0a8350729fb3b59a3c2e380da6c80f2ec40db5058b0d20b2760b10"
    end
    on_intel do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.16.0/tg-darwin-x64"
      sha256 "fde50e92593b5b5d30cc7dfa0b2ef43dc5c3f2906267f71e3d455bf259536ca5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.16.0/tg-linux-arm64"
      sha256 "3d3ff606c9430f5368de1f7c74482f9bdeb81b8f91f5b00740ccaa79a1c42fb3"
    end
    on_intel do
      url "https://github.com/neoromantic/telegram-sync-cli/releases/download/v0.16.0/tg-linux-x64"
      sha256 "78a1af4911928c1c450a5b2a35ae995e0398815b8474df4ff5f643702faa7e48"
    end
  end

  def install
    bin.install Dir["tg-*"].first => "tg"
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
