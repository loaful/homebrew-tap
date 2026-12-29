class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.14.0"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.14.0/corex_1.14.0_darwin_arm64.tar.gz"
      sha256 "90e1ef7fa83881726d31dcd953705dbf135c0d50a700c83000ffea2bebabf636"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.14.0/corex_1.14.0_darwin_amd64.tar.gz"
      sha256 "e9dc613c406a62ff4ea04277173158045c21e5322d24d20937a11925c9052814"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.14.0/corex_1.14.0_linux_arm64.tar.gz"
      sha256 "fba665ead1a7c4ab575918bd3460594d87c5bdb05782986711fd3a854e7f1124"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.14.0/corex_1.14.0_linux_amd64.tar.gz"
      sha256 "a7e934de7b96acfe998f20ecd8d063bdd78c6547cbff6b2c5aed48424b0cfc57"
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
