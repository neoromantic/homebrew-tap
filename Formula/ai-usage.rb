class AiUsage < Formula
  desc "Claude Code, Codex, Grok, and Antigravity quota and tokens per machine and team"
  homepage "https://github.com/neoromantic/ai-usage"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/neoromantic/ai-usage/releases/download/v0.16.1/ai-usage_darwin_arm64"
      sha256 "4c30db2cad225728112c39f3f8b6c06cab055c5f198969c7c79e60960b9e66b2"
    end
    on_intel do
      url "https://github.com/neoromantic/ai-usage/releases/download/v0.16.1/ai-usage_darwin_amd64"
      sha256 "dc003c62eb4c003d0163700ced2e086e161226c576e69cda1b2775830e946310"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/neoromantic/ai-usage/releases/download/v0.16.1/ai-usage_linux_arm64"
      sha256 "726daa4f30d48d1873b6abf44c3037125118ebfa66f8bf23e022794f777d41a4"
    end
    on_intel do
      url "https://github.com/neoromantic/ai-usage/releases/download/v0.16.1/ai-usage_linux_amd64"
      sha256 "ab1b4ed66ec739159edcff3f51becfd45c437895a16b3a1e1554f97a00fb7105"
    end
  end

  # A static binary: no Homebrew glibc or gcc on an older Linux.
  def add_global_deps_to_spec(*); end

  def install
    bin.install Dir["ai-usage_*"].first => "ai-usage"
  end

  def caveats
    <<~EOS
      To join a team, run `ai-usage team join` first and paste the key.
      Then run `ai-usage` once: it collects and registers a 15-minute run
      with launchd or cron. If you once ran `ai-usage schedule remove`,
      run `ai-usage schedule install` instead.
      On macOS 14 or later, `ai-usage app install` adds the menu bar app.
      Update with `brew upgrade neoromantic/tap/ai-usage` or `ai-usage update`.
      If you installed with the script before, remove that copy, such as
        rm ~/.local/bin/ai-usage
      If brew could not link ai-usage over an old copy in its bin folder:
        brew link --overwrite neoromantic/tap/ai-usage
      To remove it, run `ai-usage uninstall` first, then
        brew uninstall neoromantic/tap/ai-usage
      See https://github.com/neoromantic/ai-usage#uninstall

      ai-usage shares usage stats with its author: how often it runs, which
      features are used, errors, version and OS, tied to a random install ID.
      It never sends your files, arguments or account names, and sends
      nothing until its notice has shown once, at your first `ai-usage`.
      Turn it off with `ai-usage telemetry off` or DO_NOT_TRACK=1.
      Details: https://usage.sergeybaus.com
    EOS
  end

  test do
    ENV["AI_USAGE_TELEMETRY"] = "0"
    assert_equal "v#{version}", shell_output("#{bin}/ai-usage version").strip
  end
end
