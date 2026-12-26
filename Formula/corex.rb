class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.9.0"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.9.0/corex_1.9.0_darwin_arm64.tar.gz"
      sha256 "efa2bc47d2bdd1aeb526c3767f7bf5938b53d23fa5e4c9f4d88b3e5cd2a08596"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.9.0/corex_1.9.0_darwin_amd64.tar.gz"
      sha256 "ab46b37891ccf76ae605d43ad733a5a38bf35090a4d6f5940ebaf9a23f8e67af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.9.0/corex_1.9.0_linux_arm64.tar.gz"
      sha256 "6f84701312575cc1ffe4d849afa3cbca306a5456c435364183eb2348728d5fe6"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.9.0/corex_1.9.0_linux_amd64.tar.gz"
      sha256 "2e159d2e0b77e189fe662c0af3068436ecad1deb859c9eb241ec2e154c5d6c2c"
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
