class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.12.0"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.12.0/corex_1.12.0_darwin_arm64.tar.gz"
      sha256 "432e307865e005651511464e810a1073c8c78cc7150ca7fc3900418ed23c617d"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.12.0/corex_1.12.0_darwin_amd64.tar.gz"
      sha256 "25ef76bdb57edfb326af59b2ca5539d61ce3c06b79ffe18dcd279879452fa47c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.12.0/corex_1.12.0_linux_arm64.tar.gz"
      sha256 "cad7bfb02b625c7b3f70eee38984cef584499a55d06a2cc5683ebf96a7ad38c7"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.12.0/corex_1.12.0_linux_amd64.tar.gz"
      sha256 "1def63affdad211ff4ccacbbb58f1f1f7cead50265c1ed8e1ba3e5d805e189e2"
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
