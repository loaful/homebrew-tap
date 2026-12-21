class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.5.0"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.5.0/corex_1.5.0_darwin_arm64.tar.gz"
      sha256 "f72c1c450a360bbb84a3949d344cb8456002053d56cb8d640792051d811c2e0b"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.5.0/corex_1.5.0_darwin_amd64.tar.gz"
      sha256 "5e3ceff297caac09ff619ec17bbd782ea810b46e25760ca6cd8b62cfc0f18d4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.5.0/corex_1.5.0_linux_arm64.tar.gz"
      sha256 "8232a64a45a2346792c86023526a429f2dcf844d286a8ac1b95ab5483f5023f4"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.5.0/corex_1.5.0_linux_amd64.tar.gz"
      sha256 "ce57524b5406398c686a8944c97d59ea8fde0361239f5e5eb8993c637f670d74"
    end
  end

  def install
    bin.install "corex"
  end

  def caveats
    <<~EOS
      Install the skill and hooks for every agent found (Claude Code, Codex,
      Antigravity, Pi):
        corex install setup

      Start Codex with --no-daemon so its hooks and tools inherit the Rex pane environment.
      Codex runs new hooks only after you approve them with /hooks.
      Upgrades keep the hooks current: they run #{opt_bin}/corex.
      If `corex install status` reports anything outdated (such as the
      SKILL.md stubs or Pi extension), run `corex install setup` again.
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/corex version --text")
    assert_match "mail", shell_output("#{bin}/corex skill list --text")
  end
end
